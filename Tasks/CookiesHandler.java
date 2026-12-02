
package org.example;

import java.util.Set;
import java.util.List;
import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.Alert;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.NoAlertPresentException;

import org.openqa.selenium.support.ui.WebDriverWait;
import org.openqa.selenium.support.ui.ExpectedConditions;

import io.github.bonigarcia.wdm.WebDriverManager;

public class CookiesHandler {

    public static void main(String[] args) {

        WebDriverManager.edgedriver().setup();

        WebDriver driver = new EdgeDriver();

        WebDriverWait wait =
                new WebDriverWait(driver, Duration.ofSeconds(15));

        try {

            // Step 1: Open website
            driver.manage().window().maximize();

            driver.get("https://practice.expandtesting.com/cookie-alert");

            System.out.println("Website opened successfully!");

            // Step 2: Display cookies before handling
            Set<org.openqa.selenium.Cookie> cookies =
                    driver.manage().getCookies();

            System.out.println("\nCookies before handling:");

            for (org.openqa.selenium.Cookie cookie : cookies) {
                System.out.println(
                        cookie.getName() + " = " + cookie.getValue()
                );
            }

            // Step 3: Handle JavaScript alert if present
            try {

                Alert alert = driver.switchTo().alert();

                alert.accept();

                System.out.println("JavaScript alert accepted!");

            } catch (NoAlertPresentException e) {

                System.out.println("No JavaScript alert found.");

            }

            // Step 4: Find cookie Accept button
            List<WebElement> buttons = driver.findElements(
                    By.xpath("//button[contains(translate(normalize-space(.),"
                            + "'ABCDEFGHIJKLMNOPQRSTUVWXYZ',"
                            + "'abcdefghijklmnopqrstuvwxyz'),'accept')]")
            );

            if (!buttons.isEmpty()) {

                WebElement acceptButton = buttons.get(0);

                // Step 5: Scroll button into view
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].scrollIntoView({block:'center'});",
                        acceptButton
                );

                // Step 6: Wait until button is clickable
                wait.until(
                        ExpectedConditions.elementToBeClickable(acceptButton)
                );

                // Step 7: Click Accept button
                acceptButton.click();

                System.out.println("Cookie consent button clicked!");

            } else {

                System.out.println("Accept button not found.");

            }

            // Step 8: Display cookies after handling
            System.out.println("\nCookies after handling:");

            Set<org.openqa.selenium.Cookie> updatedCookies =
                    driver.manage().getCookies();

            for (org.openqa.selenium.Cookie cookie : updatedCookies) {

                System.out.println(
                        cookie.getName() + " = " + cookie.getValue()
                );

            }

            // Step 9: Completion message
            System.out.println("\nCookie handling test completed!");

            Thread.sleep(3000);

        } catch (Exception e) {

            System.out.println("Error occurred:");
            e.printStackTrace();

        } finally {

            // Step 10: Close browser
            driver.quit();

            System.out.println("Browser closed.");

        }
    }
}
