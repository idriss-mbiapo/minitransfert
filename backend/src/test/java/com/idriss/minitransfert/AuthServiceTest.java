package com.idriss.minitransfert.service;

import com.idriss.minitransfert.dto.request.LoginRequest;
import com.idriss.minitransfert.dto.request.RegisterRequest;
import com.idriss.minitransfert.dto.response.ApiResponse;
import com.idriss.minitransfert.dto.response.AuthResponse;
import com.idriss.minitransfert.exception.ResourceNotFoundException;
import com.idriss.minitransfert.exception.UserAlreadyExistsException;
import com.idriss.minitransfert.model.User;
import com.idriss.minitransfert.repository.UserRepository;
import com.idriss.minitransfert.security.JwtService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;
import java.util.Optional;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    @Mock
    private UserRepository userRepository;

    @Mock
    private PasswordEncoder passwordEncoder;

    @Mock
    private JwtService jwtService;

    @InjectMocks
    private AuthService authService;

    @Test
    void testRegister_Success() {

        RegisterRequest request = new RegisterRequest();
        request.setName("idriss");
        request.setEmail("idriss@test.com");
        request.setPhone("123456789");
        request.setPassword("password123");

        when(userRepository.existsByEmail(request.getEmail())).thenReturn(false);
        when(userRepository.existsByPhone(request.getPhone())).thenReturn(false);

        when(passwordEncoder.encode(request.getPassword()))
                .thenReturn("hashedPassword");

        when(userRepository.save(any(User.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));

        ApiResponse response = authService.register(request);

        assertNotNull(response);
        assertTrue(response.isSuccess());
        assertEquals("Utilisateur créé avec succès", response.getMessage());

        verify(userRepository).save(any(User.class));
    }

    @Test
    void testRegister_EmailAlreadyExists() {

        RegisterRequest request = new RegisterRequest();
        request.setName("idriss");
        request.setEmail("idriss@test.com");
        request.setPhone("123456789");
        request.setPassword("password123");

        when(userRepository.existsByEmail(request.getEmail()))
                .thenReturn(true);

        assertThrows(
                UserAlreadyExistsException.class,
                () -> authService.register(request)
        );

        verify(userRepository, never()).save(any(User.class));
    }

    @Test
    void testRegister_PhoneAlreadyExists() {

        RegisterRequest request = new RegisterRequest();
        request.setName("idriss");
        request.setEmail("idriss@test.com");
        request.setPhone("123456789");
        request.setPassword("password123");

        when(userRepository.existsByEmail(request.getEmail()))
                .thenReturn(false);

        when(userRepository.existsByPhone(request.getPhone()))
                .thenReturn(true);

        assertThrows(
                UserAlreadyExistsException.class,
                () -> authService.register(request)
        );

        verify(userRepository, never()).save(any(User.class));
    }

    @Test
    void testLogin_Success() {

        LoginRequest request = new LoginRequest();
        request.setEmail("idriss@test.com");
        request.setPassword("password123");

        User user = User.builder()
                .email(request.getEmail())
                .password("hashedPassword")
                .build();

        when(userRepository.findByEmail(request.getEmail()))
                .thenReturn(Optional.of(user));

        when(passwordEncoder.matches(
                request.getPassword(),
                user.getPassword()))
                .thenReturn(true);

        when(jwtService.generateToken(user.getEmail()))
                .thenReturn("jwt-token");

        AuthResponse response = authService.login(request);

        assertNotNull(response);
        assertEquals("jwt-token", response.getToken());
        assertEquals("Connexion réussie", response.getMessage());

        verify(jwtService).generateToken(user.getEmail());
    }

    @Test
    void testLogin_UserNotFound() {

        LoginRequest request = new LoginRequest();
        request.setEmail("idriss@test.com");
        request.setPassword("password123");

        when(userRepository.findByEmail(request.getEmail()))
                .thenReturn(Optional.empty());

        assertThrows(
                ResourceNotFoundException.class,
                () -> authService.login(request)
        );
    }

    @Test
    void testLogin_WrongPassword() {

        LoginRequest request = new LoginRequest();
        request.setEmail("idriss@test.com");
        request.setPassword("wrongPassword");

        User user = User.builder()
                .email(request.getEmail())
                .password("hashedPassword")
                .build();

        when(userRepository.findByEmail(request.getEmail()))
                .thenReturn(Optional.of(user));

        when(passwordEncoder.matches(
                request.getPassword(),
                user.getPassword()))
                .thenReturn(false);

        assertThrows(
                ResourceNotFoundException.class,
                () -> authService.login(request)
        );
    }
}