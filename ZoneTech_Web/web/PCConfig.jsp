<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>PC Configuration</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
        <link type="text/css" rel="stylesheet" href="css/style.css"/>

        <style>
            :root {
                --primary-color: #2563eb;
                --secondary-color: #1e40af;
                --accent-color: #3b82f6;
                --background-color: #f8fafc;
                --card-background: #ffffff;
                --text-primary: #1e293b;
                --text-secondary: #64748b;
                --border-color: #e2e8f0;
                --success-color: #22c55e;
                --danger-color: #ef4444;
            }

            body {
                background-color: var(--background-color);
                color: var(--text-primary);
            }

            .selected-components {
                background-color: var(--card-background);
                padding: 1.5rem;
                height: calc(100vh - 60px);
                overflow-y: auto;
                border-right: 1px solid var(--border-color);
                position: sticky;
                top: 60px;
            }

            .available-components {
                padding: 1.5rem;
                height: calc(100vh - 60px);
                overflow-y: auto;
            }

            .product {
                border: 1px solid var(--border-color);
                border-radius: 12px;
                padding: 1.25rem;
                margin-bottom: 1.5rem;
                transition: all 0.3s ease;
                background: var(--card-background);
                box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            }

            .product:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            }

            .product-img {
                position: relative;
                overflow: hidden;
                margin-bottom: 1rem;
                border-radius: 8px;
                background-color: #f8fafc;
            }

            .product-img img {
                width: 100%;
                height: 200px;
                object-fit: contain;
                transition: transform 0.3s ease;
            }

            .product:hover .product-img img {
                transform: scale(1.05);
            }

            .product-body {
                padding: 0.75rem 0;
            }

            .product-category {
                color: var(--text-secondary);
                font-size: 0.875rem;
                font-weight: 500;
                margin-bottom: 0.5rem;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            .product-name {
                font-size: 1.125rem;
                font-weight: 600;
                margin-bottom: 0.75rem;
                height: 2.5rem;
                overflow: hidden;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
            }

            .product-name a {
                color: var(--text-primary);
                text-decoration: none;
                transition: color 0.2s ease;
            }

            .product-name a:hover {
                color: var(--primary-color);
            }

            .product-price {
                color: var(--primary-color);
                font-size: 1.25rem;
                font-weight: 700;
                margin-bottom: 1rem;
            }

            .product-btns {
                display: flex;
                gap: 1rem;
                margin-bottom: 1rem;
            }

            .product-btns button {
                background: none;
                border: none;
                color: var(--text-secondary);
                cursor: pointer;
                transition: all 0.2s ease;
                padding: 0.5rem;
                border-radius: 6px;
            }

            .product-btns button:hover {
                color: var(--primary-color);
                background-color: rgba(37, 99, 235, 0.1);
            }

            .add-to-cart-btn {
                width: 100%;
                padding: 0.75rem;
                background-color: var(--primary-color);
                color: white;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                transition: all 0.2s ease;
                font-weight: 600;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 0.5rem;
            }

            .add-to-cart-btn:hover {
                background-color: var(--secondary-color);
                transform: translateY(-2px);
            }

            .selected-component {
                background-color: var(--card-background);
                border: 1px solid var(--border-color);
                border-radius: 8px;
                padding: 1rem;
                margin-bottom: 1rem;
                transition: all 0.2s ease;
            }

            .selected-component:hover {
                box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            }

            .selected-component-header {
                display: flex;
                align-items: center;
                gap: 1rem;
                margin-bottom: 0.75rem;
            }

            .selected-component-image {
                width: 60px;
                height: 60px;
                border-radius: 6px;
                object-fit: contain;
                background-color: #f8fafc;
                padding: 0.25rem;
            }

            .selected-component-info {
                flex-grow: 1;
            }

            .selected-component-name {
                font-weight: 600;
                margin-bottom: 0.25rem;
                color: var(--text-primary);
                font-size: 1rem;
            }

            .selected-component-category {
                color: var(--text-secondary);
                font-size: 0.875rem;
                margin-bottom: 0.25rem;
            }

            .selected-component-price {
                color: var(--primary-color);
                font-weight: 700;
                font-size: 1.125rem;
            }

            .selected-component-description {
                color: var(--text-secondary);
                font-size: 0.875rem;
                margin-top: 0.5rem;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
                overflow: hidden;
            }

            .selected-component-actions {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-top: 0.75rem;
                padding-top: 0.75rem;
                border-top: 1px solid var(--border-color);
            }

            .remove-component-btn {
                background: none;
                border: none;
                color: var(--danger-color);
                cursor: pointer;
                padding: 0.5rem;
                border-radius: 6px;
                transition: all 0.2s ease;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }

            .remove-component-btn:hover {
                background-color: rgba(239, 68, 68, 0.1);
            }

            .component-details-btn {
                background: none;
                border: none;
                color: var(--primary-color);
                cursor: pointer;
                padding: 0.5rem;
                border-radius: 6px;
                transition: all 0.2s ease;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }

            .component-details-btn:hover {
                background-color: rgba(37, 99, 235, 0.1);
            }

            .total-price {
                position: sticky;
                bottom: 0;
                background-color: var(--card-background);
                padding: 1.25rem;
                border-top: 1px solid var(--border-color);
                margin-top: 1rem;
                border-radius: 8px;
                box-shadow: 0 -4px 6px rgba(0,0,0,0.05);
            }

            .total-price h4 {
                color: var(--text-primary);
                font-weight: 700;
                margin-bottom: 1rem;
            }

            .total-price .btn-primary {
                background-color: var(--primary-color);
                border: none;
                padding: 0.75rem;
                font-weight: 600;
                transition: all 0.2s ease;
            }

            .total-price .btn-primary:hover {
                background-color: var(--secondary-color);
                transform: translateY(-2px);
            }

            @media (max-width: 768px) {
                .selected-components {
                    height: auto;
                    position: relative;
                    top: 0;
                }
                
                .available-components {
                    height: auto;
                }
            }
        </style>
    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <div class="container-fluid">
            <div class="row">
                <!-- Selected Components Sidebar -->
                <div class="col-md-4 selected-components">
                    <h3 class="mb-4">Selected Components</h3>
                    <div id="selectedComponents">
                        <!-- Selected components will be displayed here -->
                    </div>
                    <div class="total-price">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h4 class="mb-0">Total Price:</h4>
                            <h4 class="mb-0 text-primary">$<span id="totalPrice">0.00</span></h4>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="text-muted">Number of Components:</span>
                            <span class="badge bg-primary" id="componentCount">0</span>
                        </div>
                        <button class="btn btn-primary w-100" onclick="saveConfiguration()">
                            <i class="fas fa-save me-2"></i>Save Configuration
                        </button>
                    </div>
                </div>

                <!-- Available Components -->
                <div class="col-md-8 available-components">
                    <h3 class="mb-4">Available Components</h3>
                    <div class="row">
                        <c:forEach items="${components}" var="component">
                            <div class="col-md-6 col-lg-4 mb-4">
                                <div class="product">
                                    <div class="product-img">
                                        <img src="${component.mainImage.image_url}" alt="${component.name}">
                                    </div>
                                    <div class="product-body">
                                        <p class="product-category">${component.category.name}</p>
                                        <h3 class="product-name">${component.name}</h3>
                                        <h4 class="product-price">$${component.price}</h4>
                                        <div class="product-btns">
                                            <button class="add-to-wishlist" title="Add to wishlist">
                                                <i class="fas fa-heart"></i>
                                            </button>
                                            <button class="add-to-compare" title="Add to compare">
                                                <i class="fas fa-exchange-alt"></i>
                                            </button>
                                            <button class="quick-view" title="Quick view">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="add-to-cart">
                                        <button class="add-to-cart-btn" 
                                                data-component-id="${component.product_id}"
                                                data-component-name="${fn:escapeXml(component.name)}"
                                                data-component-price="${component.price}"
                                                data-component-description="${fn:escapeXml(component.description)}"
                                                data-component-image="${component.mainImage.image_url}"
                                                data-component-category="${component.category.name}">
                                            <i class="fas fa-shopping-cart"></i> Add to Configuration
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <script>
    let selectedComponents = [];
    let totalPrice = 0;

    document.addEventListener('DOMContentLoaded', function() {
        document.querySelectorAll('.add-to-cart-btn').forEach(button => {
            button.addEventListener('click', function() {
                const id = this.dataset.componentId;
                const name = this.dataset.componentName;
                const price = parseFloat(this.dataset.componentPrice);
                const description = this.dataset.componentDescription;
                const imageUrl = this.dataset.componentImage;
                const category = this.dataset.componentCategory;
                
                addComponent(id, name, price, description, imageUrl, category);
            });
        });
    });

    function addComponent(id, name, price, description, imageUrl, category) {
        const uniqueId = `${id}-${Date.now()}`; // Mỗi lần thêm tạo ID riêng

        selectedComponents.push({
            uniqueId,
            id,
            name,
            price,
            description,
            imageUrl,
            category
        });

        updateSelectedComponents();
        updateTotalPrice();
    }

    function removeComponent(uniqueId) {
        if (confirm('Are you sure you want to remove this component?')) {
            selectedComponents = selectedComponents.filter(c => c.uniqueId !== uniqueId);
            updateSelectedComponents();
            updateTotalPrice();
        }
    }

    function updateSelectedComponents() {
        const container = document.getElementById('selectedComponents');
        container.innerHTML = '';

        selectedComponents.forEach(component => {
            const componentElement = document.createElement('div');
            componentElement.className = 'selected-component';
            componentElement.innerHTML = `
                <div class="selected-component-header">
                    <img src="${component.imageUrl}" alt="${component.name}" class="selected-component-image">
                    <div class="selected-component-info">
                        <div class="selected-component-name">${component.name}</div>
                        <div class="selected-component-category">${component.category}</div>
                        <div class="selected-component-price">$${component.price}</div>
                    </div>
                </div>
                <div class="selected-component-description">
                    <strong>Description:</strong> ${component.description}
                </div>
                <div class="selected-component-details mt-2">
                    <div><strong>Component ID:</strong> ${component.id}</div>
                    <div><strong>Category:</strong> ${component.category}</div>
                    <div><strong>Price:</strong> $${component.price}</div>
                </div>
                <div class="selected-component-actions">
                    <button class="component-details-btn" onclick="showComponentDetails('${component.uniqueId}')">
                        <i class="fas fa-info-circle"></i> View Details
                    </button>
                    <button class="remove-component-btn" onclick="removeComponent('${component.uniqueId}')">
                        <i class="fas fa-trash-alt"></i> Remove
                    </button>
                </div>
            `;
            container.appendChild(componentElement);
        });

        document.getElementById('componentCount').textContent = selectedComponents.length;
    }

    function updateTotalPrice() {
        totalPrice = selectedComponents.reduce((sum, c) => sum + c.price, 0);
        document.getElementById('totalPrice').textContent = totalPrice.toFixed(2);
    }

    function showComponentDetails(uniqueId) {
        const component = selectedComponents.find(c => c.uniqueId === uniqueId);
        if (!component) return;

        const detailsHtml = `
            <div class="modal fade" id="componentDetailsModal" tabindex="-1">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">Component Details</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-4">
                                    <img src="${component.imageUrl}" alt="${component.name}" class="img-fluid rounded">
                                </div>
                                <div class="col-md-8">
                                    <h4>${component.name}</h4>
                                    <p><strong>Category:</strong> ${component.category}</p>
                                    <p><strong>Price:</strong> $${component.price}</p>
                                    <p><strong>Description:</strong></p>
                                    <p>${component.description}</p>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                            <button type="button" class="btn btn-danger" onclick="removeComponent('${component.uniqueId}')" data-bs-dismiss="modal">
                                <i class="fas fa-trash-alt"></i> Remove Component
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        `;

        const existingModal = document.getElementById('componentDetailsModal');
        if (existingModal) existingModal.remove();

        document.body.insertAdjacentHTML('beforeend', detailsHtml);
        new bootstrap.Modal(document.getElementById('componentDetailsModal')).show();
    }

    function saveConfiguration() {
        if (selectedComponents.length === 0) {
            alert('Please select at least one component!');
            return;
        }

        const configuration = {
            components: selectedComponents,
            totalPrice: totalPrice
        };

        fetch('save-configuration', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(configuration)
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert('Configuration saved successfully!');
            } else {
                alert('Failed to save configuration. Please try again.');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('An error occurred while saving the configuration.');
        });
    }
</script>

    </body>
</html> 