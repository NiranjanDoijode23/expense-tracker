
-- 1. Synchronize User columns and password nullability
ALTER TABLE `User`
  ADD COLUMN `plan` VARCHAR(191) NOT NULL DEFAULT 'free',
  ADD COLUMN `planExpiry` DATETIME(3) NULL,
  MODIFY COLUMN `password` VARCHAR(191) NULL;

-- 2. Add Expense composite indexes
CREATE INDEX `Expense_userId_date_idx`
ON `Expense` (`userId`, `date`);

CREATE INDEX `Expense_userId_categoryId_date_idx`
ON `Expense` (`userId`, `categoryId`, `date`);

-- 3. Add Category uniqueness constraint
CREATE UNIQUE INDEX `Category_userId_name_key`
ON `Category` (`userId`, `name`);

-- 4. Add Budget composite index
CREATE INDEX `Budget_userId_year_month_idx`
ON `Budget` (`userId`, `year`, `month`);

-- 5. Add Budget uniqueness constraint
CREATE UNIQUE INDEX `Budget_userId_year_month_categoryId_key`
ON `Budget` (`userId`, `year`, `month`, `categoryId`);
