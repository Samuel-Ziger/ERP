package com.erp.model.enums;

/**
 * Enum que representa o tipo de empresa (Pessoa Física ou Jurídica)
 */
public enum CompanyType {
    
    /**
     * Pessoa Física
     */
    PF("Pessoa Física"),
    
    /**
     * Pessoa Jurídica
     */
    PJ("Pessoa Jurídica");

    private final String description;

    CompanyType(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

