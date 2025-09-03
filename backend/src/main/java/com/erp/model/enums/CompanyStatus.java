package com.erp.model.enums;

/**
 * Enum que representa o status de uma empresa no sistema
 */
public enum CompanyStatus {
    
    /**
     * Empresa ativa e operacional
     */
    ACTIVE("Ativa"),
    
    /**
     * Empresa inativa
     */
    INACTIVE("Inativa"),
    
    /**
     * Empresa suspensa
     */
    SUSPENDED("Suspensa"),
    
    /**
     * Empresa pendente de ativação
     */
    PENDING("Pendente");

    private final String description;

    CompanyStatus(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

