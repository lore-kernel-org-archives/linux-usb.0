Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161121;
	b=QxLLa66Qo+db6fTHpmqGe6PzsyCUW/8ImTrjbe8n9eoxUG8iZECUS9KuFuPUcB5GfkXf
	 q4B4T1MPI98pNFA0+nSF2v+CaKf4LsEXxqdSKuAmyHxoJSVy7+cakN4oqABd4QxSZNtsb
	 af+95PKkUjxorU2rkEcN8LXwL4uMvI0gmto9wHGpR447l/x8tk+gDPY6rUtiHZs3/6cPA
	 BZSmszbbHJ5QgEIqR9oamqHxcTCYonVrQXSe9emiGu/VKv0whAE2Ue4KvspwwHI0qLdAy
	 bKE8Ikf8cgKmvnLl2Ymh1NM1Mvt6zmkPqPuEcZddmHnAOnywl9J9Yif6Ywsf4O4P41A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161121;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
	b=tiuT1u5diK8+RTLCLrdGeV+ywjM7570X3t22de3cxCjSU0CcBAqsOgdZaK3EV2zagqaX
	 5uoXMGsC0a+pvNDA+8djFA2zexijESQ8+k1aTKfIPuVi4xZ5RJam+2puklmT0xQGAwAj8
	 ndwyC6XrEY2U8N6uQnS4nXyyjpHWHHE8A8C4is/KwSX97mdhKoxQIxr/5n7r9kPMhhoiF
	 jL0nL4nqtYC+AEzBNlzKOxnX1K22Mjz7NTEhOYa0J0W6nrRCnS42zaigXtP5iEZC49jNQ
	 DTM3TeB7axkpZ7AkfKwBavJw7rxtB0+8+SKKU7TMmUYMwPqZ77U/lzW7wrch4kp+EiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8303E60A380C
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8303E60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1635103f8f.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=pCOMeeJxL3tOeKjhDfW5YNykcgzvoL+N0lo3YnPAeWzeREvfh2+OENs+XTrCcedkGZ
         uSPn35OQorOROehOWglHWuP/M0l1U2NfXKtBbnvVQsZaB7Gx905qIwCSj5Le8T4DV98y
         cs0bDQKbUbeBJ6t0WboaGgW3yOD8Qf28mYhnFWLlgf3uUaCrcq1LkynXlE4pBhNK6CtC
         OpkxywnFtHLRTL+sKnt4UGhUTaTbQ0j2Ouj4T1f3zzLVkQV+Hf14ay4hPymMYEXda2aJ
         hn/dBwJxQpRKQEz05SFWsxiyqnFTUuKgR5We9a++n244LYZDPlBpvFLtfpGFjKOw6wAP
         8ISQ==
X-Forwarded-Encrypted: i=1; AL+hErGGd/hosQRPL10/J07nOuLyWjCdDQ0Jo1u5P8AIRdMsL79+IZwkBTd9+Y7gkRxdYLQ/wGx4vENpOCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZFfwZDD3TpAScOv9cUQX1KGOhGgsSst2sfh8qgwEV219iD8ik
	zN/kFgAA4KQQHumKumkH+AygTVxxiKs988lgTNw9Rqc8mOim56rQqWB8
X-Gm-Gg: AZFdTZdPNac4aZ3fuJj8KbpiAn7oMGxEtXvAdcZlj4zokT/80j4AuUqk7j1UmBUgciR
	+4NWqcRzIoMARwT9Mm/8nYm91DyCPNF1lN6m3SDk1PheYknSmZC4nNjxZ6/ViFxhltzeuLfWIRh
	dlRjIgWF9rduPcWNV2DEL+BldT9jyLbsN7DgeWOZV0tObl3ZH7otw6+iHSs6YiSX+SgTeMeUbqC
	sEgmoHHLynQc16RtaFkYBkhDYkWlr6EWo5kOtoZNhdBKEJufnwiaaPJEkXLUZ0XCkIuZkefAiYL
	03cfIcF6RoZzcsOk1CjnFD+3XUapNb0gmHSXVLBy4kvXtge8gDZiKlWxD1UMPQgO44Fao/l5+ku
	rYdqMKItGDKjmnrdfdpcb34MCNbDLi8yKn6zmnmqCG+4cjHQhhq239iQZSnffQ0Plioyf64Mhjc
	axTV6ppoYaoYVkVzNmvlxu44W5EBFZ7UGqcy+uVE+U6FXaOhuzD8W7HzyOvC8thlJ62nXMjOWX7
	/wvBqwgZY7lsGK3Jx26dVlPqPmq3cOZtUbmdyoPx6RhryEnInM9qPg42MWoj0Mfb1rvhYrnHSDz
	8AApeg/2o93442j9q9L58jnjPXqT9dDYvXX5KF98UIey3h1e4w9/sIv0m2oM1Zvp332565LMxMH
	Tss/52HHB34NQfo8km1dMxRQM
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1

