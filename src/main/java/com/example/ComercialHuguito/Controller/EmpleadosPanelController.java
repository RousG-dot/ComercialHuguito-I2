package com.example.ComercialHuguito.Controller;

import com.example.ComercialHuguito.Repository.ClientesRepository;
import com.example.ComercialHuguito.Repository.EmpleadoRepository;
import com.example.ComercialHuguito.Repository.ProductosRepository;
import com.example.ComercialHuguito.Services.EstadisticasService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.LinkedHashMap;
import java.util.Map;

@Controller
@RequestMapping("/empleados")
public class EmpleadosPanelController {

    @Autowired
    private EmpleadoRepository empleadoRepository;

    @Autowired
    private ProductosRepository productosRepository;

    @Autowired
    private ClientesRepository clientesRepository;

    @Autowired
    private EstadisticasService estadisticasService;

    @GetMapping("/vistaempleados")
    public String mostrarVistaEmpleado(Model model) {
        model.addAttribute("totalEmpleados", empleadoRepository.count());
        model.addAttribute("totalProductos", productosRepository.countByCantidadGreaterThan(0));
        model.addAttribute("totalClientes", clientesRepository.count());

        Map<String, Long> productosPorSemana = new LinkedHashMap<>(estadisticasService.obtenerProductosPorSemana());
        productosPorSemana.remove("Semana null");
        model.addAttribute("productosPorSemana", productosPorSemana);
        model.addAttribute("clientesPorSemana", estadisticasService.obtenerClientesPorSemana());

        return "empleados/vistaempleados"; // Asegúrate que está en templates/empleados/vistaempleados.html
    }
}
