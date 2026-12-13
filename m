Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=kPJfAHwXzG0K/8y75/0IQrJ8ak2iFNqt0OFmELCvNUYfAsDQTDKdRgZgQBGH/MNvu0TK
	 K4+T1+7oBR0oibSV0VKE67SPrPwWC5re2xBFfxkK6GmUdCEpV1fBGOmGAuRYr7Mv3ckQj
	 AD/fBUi1EVUCKnpXYCrMSRhcPKZcYhX8Z0DwqX6GOIWBhJNL5fwVtqlOs97ctizDrPOtW
	 CB46KwdOuR0eQh9sRGW3Sydbey+UriC1JAwilu2qRRGRTJnYm0ecmdwypgJup5Qm1t3Lv
	 ZbpCiPC/9N0xkwaE5/6/0SnmzCILli/vtj3bUSGczo603zKjg/YIvFA78rHs60si87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
	b=Hfvq7K4KO+Hy45GzwIcbMtTIMZnjr4QBap6bURp5LVmfwEiOuhYu8c0neB7yZqCiNmFP
	 /LG3ktTkpJ17K/EqM7UGIlBuFd+pvtuhDpS7B4Wc+VbqZpmjs9L1eyyRzvdmwc38v3/lq
	 KWDsXNYMrNMmEuOG28aTMfFpCm2/90LjFeGj2zjmFyR3kIpHevVwkxUZKIENY8othmSlr
	 HyDpbxQao4CSkt7bolk83ydc4HUNIw0C6PR0kah8/cNCJrjORZ95nOXMxHAmtUE6m+SqC
	 3tJzbZnnU1N82P536MS/dWTjFOsJ66B7+Am0gVpzb+mQGZna7LoObCW8Mnea/NFUUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C22606A6BA
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C22606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808318f8f.2
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=LTQgRrxSP2py/u2kxUR7/Dv3bUzvkizhX3BswbI8MD0tE23FYrGl/IN2zE885awdUc
         sEyHLtLMForCezHHTZlmydi4j1U9yfiNb5VhJYk2WcDOnZmGAL3h8TML46J0i98ixFwI
         QRgPqoslXY1aROic2oYC6w5tr1zLmwRiRO1S0YYZJF1q551vyjZC//asCWQ371j6LCGI
         0L6mRTxz/I5MODjQ9MYXA0T7rjpJWHyjR5eO8f+Or07DMJo9qIN5VfjRjyJE6+FISKjp
         2Z7L0tiYO/xzfkg5s8C/5YAmQ7fU4WwexRVnQVBcOnvSTdL9L5Amm9fjLAZSnR8fpKCs
         AYJA==
X-Forwarded-Encrypted: i=1; AL+hErGDlvpKEIR0nWzSrM8yORpHBLOcEHKMBI+ycAap2xkE5lVdR4/QsHJ4VvqLNu7ooUgWK6EuMZ2T9Ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEBCGFNbQHyrgBNq7BgmkBsvX2KLGT6gny5MVBDKuRr5DGHCrH
	5t4bvPksowaeokCLrE0UJNrGVaM/wu0M/NC/uFBkQUKwycr1JDPpOTei
X-Gm-Gg: AZFdTZfQ9QKBe7MzJv/SjKBsnhJCJ6TjfFDWxPKUxTZxrMRDdBs1ABJ+w+pBnAgZgID
	yikjik+JZqLpQ1SWQp70q7DMvoTrt5Qi++QZL/qwZsDoZgpPhfXknCOf529FBXn/orGQvIkN1UN
	CKQus3NL22NeJnVWkJhdKwkF+FdkWEV4wXlyslvfM9z7fwk89ofPS64dLbZLq/jEFKzLB8RIiWE
	nyuxOaFUeXbefRDXvuJ7O77RARwzQ4GGGQHqmMXW//Px2l8OKjmYm8v3FVq1SP6CD3EGTed0caW
	loTU496E3rZNURdkGiVVhcpi5VG0jaRke6PgY4lvLik6oWCFbmeO2vwh8soAAXfCv0p17cOZ7wN
	aJCQ+BgQyGVBkgqpn69uRn2d77NjzG4INOj+rSBhcRlHThDNhS8u2ph5gOtCJ+ZRxrTreN2xHCG
	itrrfx0a5PR9sPQPJb35fJ13ZKhwAs+jPJPbpgcQSM/HhSSwHNGzG0vFLyvkWCqNkcP5N9WcX8E
	loJMZDaok7J3/ep7uPB8SOCZJ6mgTCs1jdwT6MQfwRZpQKYhCYvEvDzPcLhC0l9spdSWYwyoXml
	FfEEikPZeOV6iLFD31mSVgYYifOJh7TWdEru0W4YTzrspaazQO6jGl3jk0SbGgBnjK3JoNlHlp0
	tjgaSbG3fhNww2PVmIOc6pStZ
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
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
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

