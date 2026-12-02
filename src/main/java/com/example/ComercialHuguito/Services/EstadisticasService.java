package com.example.ComercialHuguito.Services;

import com.example.ComercialHuguito.DAO.ProductoDAO;
import com.example.ComercialHuguito.DAO.ProveedorDAO;
import com.example.ComercialHuguito.Repository.ClientesRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

// Marca esta clase como un servicio de Spring, lo que permite que sea detectada y gestionada por el contenedor
@Service
public class EstadisticasService {

    // Inyecta la dependencia de ProductoDAO para acceder a los datos de productos
    @Autowired
    private ProductoDAO productoDAO;

    // Inyecta la dependencia de ProveedorDAO para acceder a los datos de proveedores
    @Autowired
    private ProveedorDAO proveedorDAO;

    @Autowired
    private ClientesRepository clientesRepository;

    // Método público que retorna un mapa con la cantidad de productos registrados por semana
    public Map<String, Long> obtenerProductosPorSemana() {
        // Llama al método del DAO que realiza la consulta a la base de datos
        return productoDAO.contarProductosPorSemana();
    }

    // Método público que retorna un mapa con la cantidad de proveedores registrados por semana
    public Map<String, Long> obtenerProveedoresPorSemana() {
        // Llama al método del DAO que realiza la consulta a la base de datos
        return proveedorDAO.contarProveedoresPorSemana();
    }

    public Map<String, Long> obtenerClientesPorSemana() {
        List<Object[]> resultados = clientesRepository.contarClientesPorSemana();
        Map<String, Long> datos = new LinkedHashMap<>();

        for (Object[] fila : resultados) {
            datos.put("Semana " + fila[0], ((Number) fila[1]).longValue());
        }

        return datos;
    }
}
