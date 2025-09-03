package com.erp.model.enums;

/**
 * Enum que representa o status de um produto no sistema
 */
public enum ProductStatus {
    
    /**
     * Produto ativo e disponível para venda
     */
    ACTIVE("Ativo"),
    
    /**
     * Produto inativo
     */
    INACTIVE("Inativo"),
    
    /**
     * Produto descontinuado
     */
    DISCONTINUED("Descontinuado"),
    
    /**
     * Produto em desenvolvimento
     */
    DEVELOPMENT("Em desenvolvimento");

    private final String description;

    ProductStatus(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }
}

