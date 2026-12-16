Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391027;
	b=snX76r+yXYe1qZTZJSpnbTG8MKlP1D+E4FaXaM3iVKB2zEYtgHba27tiBl4K9d5pidit
	 OHjXzi2Idlg9yMQ8A6XwwQfx/565mhimSYTOeU+C3VYaxP5aa+r2om7jnDuoe0etBelPn
	 ua/j0N3w7LK5MwRIxUB6X5ayKlkIEfHlOmarg9Slo8plpjMCZ6xt9cxzY6oFGjVGrAWWA
	 9PXhScSY8Ousd89/t7BfNlGa7yq0bqD68+tNpjWJfZCNmyBO+VcFNt/QXG9lj7tb8EZS1
	 +JLLc6CQlMuJXol6FZwtGyGHy4c4bBFRfOz1PXAfLJdpBAkCW6WTLLgtpzTh3H0NVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=3Aj2oHgvCZCX8BFbpSONpM/4ZRkNVaUsydFoZlBJh64=;
	b=w4qOFAZV2ZMH5Q9grsuhV3NLfUUVbSDZvTpX63ItW+XXn/tSenMTt11cdp8NXuQFftSo
	 +DZSYJ8tFTvDYInT8A4fw/iwMi9qAgxifCLmUQfbweXRHrWD99p0JMnMEHl6MR0RtogEW
	 KB7/5b/UksAulXFIi0uK6j0rJEs/o4fMBQvAZqDOx3JoerHjfNAKPhETROEADay0URPVv
	 q6EqNQskvqfX7XRI22JxrYcWEKHM3LpFO8WwaotBZgrljvNL6hN8DU+y011/j0YG9+JPs
	 CMQXVPpoz+Z7HqH1ar/WrmhqqB6j8OohvFuFQCufryjx1nuPFYQp5J5v9N1K64EiV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=EaS0CM5Y;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E97B606A329;
	Wed, 16 Dec 2026 03:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E97B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=EaS0CM5Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=3Aj2oHgvCZCX8BFbpSONpM/4ZRkNVaUsydFoZlBJh64=;
  b=EaS0CM5Ym06ud+6AgXK5+KzfZcUBSpFwCKSUIdclVtb63YCwIsp2aB6r
   prF17gt8DenypeUOIve/NGidrVgVD/O3AN8Svfu+yyk8+lbFQVqEuZ+YJ
   gWiP2seXUDKDLIqa7u26PdVhhA6g/QDzua10zJPuhBSTkRhqZyYrLPGtf
   EGiAtQpEpI4DkAyW3Wh8lNQj9Yu0bOwGF8HuxN/Z0gVTDkZcnpqy3xTO2
   PUe06/4gjcSBjsS13oapFSTQNF6P3jJ/IEO+m4Qe72TYtlLW7GWVMLEOA
   pPO1l7Hc4kIuswnJlX0QWsn47EWXZq/GNAcSVd7UgtMB8QsYSsRPDLkDB
   A==;
X-CSE-ConnectionGUID: DE+kkzxoS9mZi45m0ETvHA==
X-CSE-MsgGUID: knmGizKqRNygCmoSTkfX+w==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 16 Dec 2026 11:16:56 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6BG3Gqne011696;
	Wed, 16 Dec 2026 11:16:52 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 3E1492F13;
	Wed, 16 Dec 2026 11:16:52 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Wed, 16 Dec 2026 11:17:41 +0800
Subject: [PATCH v5 2/2] usb: typec: ucsi: itepd: Update descriptions for
 IT885x and IT527x series
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-ucsi-itepd-it527x-v5-2-e6f5b04d4556@ite.com.tw>
References: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
In-Reply-To: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6BG3Gqne011696

From: Amber Kao <amber.kao@ite.com.tw>

The IT527x series and the IT8855, IT8856 and IT8857 run the same UCSI
firmware codebase as the IT8851 and are handled by this driver through
the "ite,it8851" fallback compatible. Update the Kconfig prompt, help
text and module description to cover the IT885x and IT527x series.

Signed-off-by: Amber Kao <amber.kao@ite.com.tw>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/usb/typec/ucsi/Kconfig      | 8 ++++----
 drivers/usb/typec/ucsi/ucsi_itepd.c | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/Kconfig b/drivers/usb/typec/ucsi/Kconfig
index 7c42f59a07ca..e116d2b137e1 100644
--- a/drivers/usb/typec/ucsi/Kconfig
+++ b/drivers/usb/typec/ucsi/Kconfig
@@ -105,15 +105,15 @@ config UCSI_HUAWEI_GAOKUN
 	  called ucsi_huawei_gaokun.
 
 config UCSI_ITEPD
-	tristate "UCSI Interface Driver for ITE IT8851/IT8853"
+	tristate "UCSI Interface Driver for ITE IT885x and IT527x series"
 	depends on I2C
 	depends on DRM || !DRM
 	select DRM_AUX_HPD_BRIDGE if DRM_BRIDGE && OF
 	help
 	  This driver enables UCSI support on platforms that expose an
-	  ITE IT8851/IT8853 Type-C Power Delivery controller over an I2C
-	  interface.  It also supports DisplayPort alternate mode, including
-	  HPD notification through the DRM bridge.
+	  ITE IT885x or IT527x series Type-C Power Delivery controller
+	  over an I2C interface.  It also supports DisplayPort alternate
+	  mode, including HPD notification through the DRM bridge.
 
 	  To compile the driver as a module, choose M here: the module
 	  will be called ucsi_itepd.
diff --git a/drivers/usb/typec/ucsi/ucsi_itepd.c b/drivers/usb/typec/ucsi/ucsi_itepd.c
index 9778d1fb156d..d3938e7c3cbd 100644
--- a/drivers/usb/typec/ucsi/ucsi_itepd.c
+++ b/drivers/usb/typec/ucsi/ucsi_itepd.c
@@ -763,5 +763,5 @@ static struct i2c_driver itepd_driver = {
 module_i2c_driver(itepd_driver);
 
 MODULE_AUTHOR("Jeson Yang <jeson.yang@ite.com.tw>");
-MODULE_DESCRIPTION("UCSI driver for ITE IT8851 and IT8853 Type-C PD controllers");
+MODULE_DESCRIPTION("UCSI driver for ITE IT885x/IT527x Type-C PD controllers");
 MODULE_LICENSE("GPL");

-- 
2.53.0

