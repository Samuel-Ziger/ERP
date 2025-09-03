package com.erp.model.enums;

/**
 * Enum que representa o tipo de cliente (Pessoa Física ou Jurídica)
 */
public enum CustomerType {
    
    /**
     * Pessoa Física
     */
    PF("Pessoa Física"),
    
    /**
     * Pessoa Jurídica
     */
    PJ("Pessoa Jurídica");

    private final String description;

    CustomerType(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

