package com.erp.model.enums;

/**
 * Enum que representa o tipo de produto no sistema
 */
public enum ProductType {
    
    /**
     * Produto físico
     */
    PRODUCT("Produto"),
    
    /**
     * Serviço
     */
    SERVICE("Serviço"),
    
    /**
     * Kit/Pacote
     */
    KIT("Kit"),
    
    /**
     * Matéria-prima
     */
    RAW_MATERIAL("Matéria-prima"),
    
    /**
     * Produto acabado
     */
    FINISHED_GOOD("Produto acabado");

    private final String description;

    ProductType(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

