package com.essalud.proyecto.utilitarios;

import java.util.List;

public class UtilsJson {

    public static String jsonArrayStrings(List<String> lista) {
        if (lista == null || lista.isEmpty()) return "[]";
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            sb.append("\"").append(lista.get(i) == null ? "" : lista.get(i).replace("\"", "'")).append("\"");
            if (i < lista.size() - 1) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }

    public static String jsonArrayInts(List<Integer> lista) {
        if (lista == null || lista.isEmpty()) return "[]";
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            sb.append(lista.get(i) == null ? 0 : lista.get(i));
            if (i < lista.size() - 1) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }
}
