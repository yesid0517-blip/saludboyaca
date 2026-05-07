package co.sena.cimm.adso.saludboyaca.util;

import co.sena.cimm.adso.saludboyaca.dto.Cita;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Genera comprobantes de cita médica en PDF usando iText 5.
 * El PDF se escribe directamente al response HTTP — el navegador
 * lo descarga o muestra automáticamente.
 */
public class PDFGenerator {

    // ── Colores institucionales SaludBoyacá ───────────────────────
    private static final BaseColor COLOR_PRIMARIO  = new BaseColor(26,  82,  118); // #1A5276
    private static final BaseColor COLOR_SENA      = new BaseColor(57,  169,   0); // #39A900
    private static final BaseColor COLOR_GRIS      = new BaseColor(44,  62,   80); // #2C3E50
    private static final BaseColor COLOR_FONDO     = new BaseColor(234, 240, 247); // #EAF0F7
    private static final BaseColor COLOR_BLANCO    = BaseColor.WHITE;

    // ── Fuentes ────────────────────────────────────────────────────
    private static final Font FUENTE_TITULO    = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD,   COLOR_BLANCO);
    private static final Font FUENTE_SUBTITULO = new Font(Font.FontFamily.HELVETICA, 11, Font.NORMAL, COLOR_BLANCO);
    private static final Font FUENTE_SECCION   = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD,   COLOR_PRIMARIO);
    private static final Font FUENTE_ETIQUETA  = new Font(Font.FontFamily.HELVETICA,  9, Font.BOLD,   COLOR_GRIS);
    private static final Font FUENTE_VALOR     = new Font(Font.FontFamily.HELVETICA,  9, Font.NORMAL, COLOR_GRIS);
    private static final Font FUENTE_ESTADO    = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD,   COLOR_SENA);
    private static final Font FUENTE_PIE       = new Font(Font.FontFamily.HELVETICA,  8, Font.ITALIC, BaseColor.GRAY);

    /**
     * Genera el comprobante PDF y lo escribe al HttpServletResponse.
     * El navegador recibe el PDF con headers de descarga.
     *
     * @param response  HttpServletResponse donde se escribe el PDF
     * @param cita      Objeto Cita con todos sus datos (paciente, médico, especialidad)
     */
    public static void generarComprobante(HttpServletResponse response, Cita cita)
            throws DocumentException, IOException {

        // Configurar el response para que el navegador descargue el PDF
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
            "attachment; filename=\"comprobante-cita-" + cita.getId() + ".pdf\"");

        // Crear documento PDF tamaño carta con márgenes
        Document documento = new Document(PageSize.LETTER, 50, 50, 50, 50);
        PdfWriter.getInstance(documento, response.getOutputStream());
        documento.open();

        // ── Encabezado institucional ───────────────────────────────
        agregarEncabezado(documento);

        // ── Número de comprobante ──────────────────────────────────
        agregarNumeroComprobante(documento, cita.getId());

        // ── Datos de la cita ───────────────────────────────────────
        agregarDatosCita(documento, cita);

        // ── Datos del paciente ─────────────────────────────────────
        agregarDatosPaciente(documento, cita);

        // ── Instrucciones para el paciente ─────────────────────────
        agregarInstrucciones(documento);

        // ── Pie de página ──────────────────────────────────────────
        agregarPie(documento);

        documento.close();
    }

    // ── Métodos privados ───────────────────────────────────────────

    private static void agregarEncabezado(Document doc) throws DocumentException {
        // Tabla de 2 columnas: logo/nombre a la izquierda, info a la derecha
        PdfPTable tabla = new PdfPTable(2);
        tabla.setWidthPercentage(100);
        tabla.setWidths(new float[]{60, 40});

        // Celda izquierda — nombre del sistema
        PdfPCell celdaIzq = new PdfPCell();
        celdaIzq.setBackgroundColor(COLOR_PRIMARIO);
        celdaIzq.setPadding(15);
        celdaIzq.setBorder(Rectangle.NO_BORDER);

        Paragraph titulo = new Paragraph("SaludBoyacá", FUENTE_TITULO);
        titulo.setSpacingAfter(4);
        celdaIzq.addElement(titulo);
        celdaIzq.addElement(new Paragraph("Centro de Salud Municipal de Paipa, Boyacá", FUENTE_SUBTITULO));
        tabla.addCell(celdaIzq);

        // Celda derecha — tipo de documento
        PdfPCell celdaDer = new PdfPCell();
        celdaDer.setBackgroundColor(COLOR_SENA);
        celdaDer.setPadding(15);
        celdaDer.setBorder(Rectangle.NO_BORDER);
        celdaDer.setHorizontalAlignment(Element.ALIGN_CENTER);
        celdaDer.setVerticalAlignment(Element.ALIGN_MIDDLE);

        Font fuenteDoc = new Font(Font.FontFamily.HELVETICA, 13, Font.BOLD, COLOR_BLANCO);
        celdaDer.addElement(new Paragraph("COMPROBANTE DE CITA", fuenteDoc));
        Font fuenteDoc2 = new Font(Font.FontFamily.HELVETICA, 9, Font.NORMAL, COLOR_BLANCO);
        celdaDer.addElement(new Paragraph("SENA · CIMM · Regional Boyacá", fuenteDoc2));
        tabla.addCell(celdaDer);

        doc.add(tabla);
        doc.add(new Paragraph(" ")); // espacio
    }

    private static void agregarNumeroComprobante(Document doc, int idCita)
            throws DocumentException {
        PdfPTable tabla = new PdfPTable(1);
        tabla.setWidthPercentage(100);

        PdfPCell celda = new PdfPCell();
        celda.setBackgroundColor(COLOR_FONDO);
        celda.setPadding(10);
        celda.setBorder(Rectangle.BOX);
        celda.setBorderColor(new BaseColor(174, 214, 241));

        Font fuenteNum = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, COLOR_PRIMARIO);
        celda.addElement(new Paragraph("Número de comprobante: #" + String.format("%05d", idCita), fuenteNum));
        tabla.addCell(celda);

        doc.add(tabla);
        doc.add(new Paragraph(" "));
    }

    private static void agregarDatosCita(Document doc, Cita cita) throws DocumentException {
        // Título de sección
        Paragraph seccion = new Paragraph("INFORMACIÓN DE LA CITA", FUENTE_SECCION);
        seccion.setSpacingBefore(10);
        seccion.setSpacingAfter(6);
        doc.add(seccion);

        // Línea separadora
        doc.add(crearLinea());

        // Tabla de datos en 4 columnas: etiqueta | valor | etiqueta | valor
        PdfPTable tabla = new PdfPTable(4);
        tabla.setWidthPercentage(100);
        tabla.setWidths(new float[]{25, 25, 25, 25});
        tabla.setSpacingBefore(8);

        agregarFila(tabla, "Fecha de la cita:", String.valueOf(cita.getFechaCita()),
                           "Hora:",             String.valueOf(cita.getHoraCita()));

        agregarFila(tabla, "Especialidad:", cita.getEspecialidad().getNombre(),
                           "Estado:",       formatearEstado(cita.getEstado()));

        agregarFila(tabla, "Médico:",
                    "Dr. " + cita.getMedico().getNombres() + " " + cita.getMedico().getApellidos(),
                    "Motivo:", cita.getMotivo() != null ? cita.getMotivo() : "No especificado");

        doc.add(tabla);
        doc.add(new Paragraph(" "));
    }

    private static void agregarDatosPaciente(Document doc, Cita cita) throws DocumentException {
        Paragraph seccion = new Paragraph("DATOS DEL PACIENTE", FUENTE_SECCION);
        seccion.setSpacingBefore(10);
        seccion.setSpacingAfter(6);
        doc.add(seccion);

        doc.add(crearLinea());

        PdfPTable tabla = new PdfPTable(4);
        tabla.setWidthPercentage(100);
        tabla.setWidths(new float[]{25, 25, 25, 25});
        tabla.setSpacingBefore(8);

        agregarFila(tabla,
            "Nombre completo:",
            cita.getPaciente().getNombres() + " " + cita.getPaciente().getApellidos(),
            "Documento:",
            cita.getPaciente().getDocumento());

        doc.add(tabla);
        doc.add(new Paragraph(" "));
    }

    private static void agregarInstrucciones(Document doc) throws DocumentException {
        // Caja de instrucciones con fondo azul claro
        PdfPTable tabla = new PdfPTable(1);
        tabla.setWidthPercentage(100);
        tabla.setSpacingBefore(10);

        PdfPCell celda = new PdfPCell();
        celda.setBackgroundColor(new BaseColor(214, 234, 248)); // #D6EAF8
        celda.setPadding(12);
        celda.setBorder(Rectangle.BOX);
        celda.setBorderColor(new BaseColor(46, 134, 193));

        Font fuenteInstr = new Font(Font.FontFamily.HELVETICA, 9, Font.BOLD, COLOR_PRIMARIO);
        celda.addElement(new Paragraph("INSTRUCCIONES PARA EL PACIENTE", fuenteInstr));

        Font fuenteItem = new Font(Font.FontFamily.HELVETICA, 8, Font.NORMAL, COLOR_GRIS);
        celda.addElement(new Paragraph("• Llegue 15 minutos antes de su cita.", fuenteItem));
        celda.addElement(new Paragraph("• Traiga este comprobante impreso o en su celular.", fuenteItem));
        celda.addElement(new Paragraph("• Presente su documento de identidad en recepción.", fuenteItem));
        celda.addElement(new Paragraph("• Si no puede asistir, cancele su cita con anticipación.", fuenteItem));
        celda.addElement(new Paragraph("• Para más información: Centro de Salud Municipal de Paipa, Boyacá.", fuenteItem));

        tabla.addCell(celda);
        doc.add(tabla);
    }

    private static void agregarPie(Document doc) throws DocumentException {
        doc.add(new Paragraph(" "));
        doc.add(crearLinea());

        Paragraph pie = new Paragraph(
            "Documento generado por SaludBoyacá — SENA · CIMM · Regional Boyacá · 2026",
            FUENTE_PIE);
        pie.setAlignment(Element.ALIGN_CENTER);
        pie.setSpacingBefore(8);
        doc.add(pie);
    }

    // ── Métodos auxiliares ─────────────────────────────────────────

    /**
     * Agrega una fila de 4 celdas (etiqueta-valor-etiqueta-valor) a la tabla.
     */
    private static void agregarFila(PdfPTable tabla,
                                     String etiq1, String val1,
                                     String etiq2, String val2) {
        tabla.addCell(crearCeldaEtiqueta(etiq1));
        tabla.addCell(crearCeldaValor(val1));
        tabla.addCell(crearCeldaEtiqueta(etiq2));
        tabla.addCell(crearCeldaValor(val2));
    }

    private static PdfPCell crearCeldaEtiqueta(String texto) {
        PdfPCell celda = new PdfPCell(new Phrase(texto, FUENTE_ETIQUETA));
        celda.setBackgroundColor(new BaseColor(245, 248, 250));
        celda.setPadding(7);
        celda.setBorderColor(new BaseColor(189, 195, 199));
        return celda;
    }

    private static PdfPCell crearCeldaValor(String texto) {
        PdfPCell celda = new PdfPCell(new Phrase(texto != null ? texto : "—", FUENTE_VALOR));
        celda.setPadding(7);
        celda.setBorderColor(new BaseColor(189, 195, 199));
        return celda;
    }

    private static PdfPTable crearLinea() throws DocumentException {
        PdfPTable linea = new PdfPTable(1);
        linea.setWidthPercentage(100);
        PdfPCell celda = new PdfPCell();
        celda.setBackgroundColor(COLOR_PRIMARIO);
        celda.setBorder(Rectangle.NO_BORDER);
        celda.setFixedHeight(2f);
        linea.addCell(celda);
        return linea;
    }

    private static String formatearEstado(String estado) {
        if (estado == null) return "—";
        switch (estado) {
            case "PROGRAMADA":  return "Programada";
            case "CONFIRMADA":  return "Confirmada";
            case "ATENDIDA":    return "Atendida";
            case "CANCELADA":   return "Cancelada";
            default:            return estado;
        }
    }
}