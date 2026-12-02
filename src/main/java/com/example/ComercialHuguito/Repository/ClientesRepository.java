package com.example.ComercialHuguito.Repository;

import com.example.ComercialHuguito.Models.Clientes;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ClientesRepository extends JpaRepository<Clientes,Integer> {

    Clientes findByEmail(String email);
    List<Clientes> findByRole(String role);
    boolean existsByEmail(String email);

    @Query("SELECT FUNCTION('YEARWEEK', c.createdAt), COUNT(c) FROM Clientes c " +
            "WHERE c.createdAt IS NOT NULL " +
            "GROUP BY FUNCTION('YEARWEEK', c.createdAt) " +
            "ORDER BY FUNCTION('YEARWEEK', c.createdAt)")
    List<Object[]> contarClientesPorSemana();
}
