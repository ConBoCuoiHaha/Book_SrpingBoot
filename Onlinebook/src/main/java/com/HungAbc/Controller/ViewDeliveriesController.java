package com.HungAbc.Controller;

import com.HungAbc.DAO.*;
import com.HungAbc.Model.Cart;
import com.HungAbc.Model.Customer;
import com.HungAbc.Model.InCargo;
import com.HungAbc.Model.PurchaseRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("viewdeliveries")
public class ViewDeliveriesController {
    private CartDAO cartDAO;
    private CourierCompanyDAO courierCompanyDAO;
    private CustomerDAO customerDAO;
    private InCargoDAO inCargoDAO;
    private PurchaseRequestDAO purchaseRequestDAO;

    public ViewDeliveriesController(CartDAO cartDAO, CourierCompanyDAO courierCompanyDAO, CustomerDAO customerDAO, InCargoDAO inCargoDAO, PurchaseRequestDAO purchaseRequestDAO) {
        this.cartDAO = cartDAO;
        this.courierCompanyDAO = courierCompanyDAO;
        this.customerDAO = customerDAO;
        this.inCargoDAO = inCargoDAO;
        this.purchaseRequestDAO = purchaseRequestDAO;
    }

    @GetMapping("/listdeliveriessituations")
    public String manageDeliveriesMainPage(Model model, @RequestParam(defaultValue = "0") int page, HttpSession session){

        List<Boolean> isReceived = new ArrayList<>();
        List<Float> totalOfOrders = new ArrayList<>();
        List<PurchaseRequest> validOrders = new ArrayList<>();

        for (PurchaseRequest purchaseRequest : purchaseRequestDAO.findAll()) {
            if (purchaseRequest.getIsConfirmed() != 1) {
                continue;
            }

            List<Cart> carts = purchaseRequest.getCarts();
            if (carts == null || carts.isEmpty()) {
                continue;
            }

            Cart firstCart = carts.get(0);
            Customer customer = firstCart.getCustomer();
            if (customer == null || customerDAO.findById(customer.getId()) == null) {
                continue;
            }

            InCargo inCargo = purchaseRequest.getInCargo();
            if (inCargo == null) {
                continue;
            }

            float total = 0;
            for (Cart cart : carts) {
                    if (cart.getBookId() != null) {
                        total += cart.getBookId().getPrice() * cart.getCount();
                    }
            }
            totalOfOrders.add(total);

            LocalDateTime arriveTime = inCargo.getArrivalDate();
            LocalDateTime now = LocalDateTime.now();
            boolean onTheWay = arriveTime != null && (now.isBefore(arriveTime) || now.isEqual(arriveTime));
            isReceived.add(onTheWay);

            validOrders.add(purchaseRequest);
        }

        model.addAttribute("confirmationSituation", isReceived);
        model.addAttribute("theTotalOfOrders", totalOfOrders);
        model.addAttribute("theorders", validOrders);

        return "admin/delivery-situations";
    }


}


