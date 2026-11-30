Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020340;
	b=akcOwGwKmyMZdl2gxrQcPkkt/H/f7keuj+w7CahCDrn4ooIvjuS/K1YfSnkl/1zXamNS
	 RTYflDC+OobNbO+lRIxuiRA9DdVfMV39Fsyhk+Pavc+4AfwvJ9WvtiyBdcg3lRucta6nS
	 fh2VjlcM50OvqQl1ZST2snfq03Pt29n7Wzz54cMEzLvcx6nXNHAM3VXOhkJ2saIRobnUf
	 wp0plrO60Fm1nsO63DhOkK7eydFMQLW8KgFMRfY81UI16VxWYBQRIp4dFZiCqfqsSo6M5
	 iGjLKWXziMPxyd+aU3sTuRX6JbxkgOnWY8nkxxe+wOPE2r7tMZNmLhndbx58Z28cEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020340;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=+jN0VcdpvLekZruacmIw0jXDrzU60lSohURpZVwtWFI=;
	b=W4zqOTGo3r+OPZdZSVF9p4wxzgywrRPT6P0S6CXy1+1H/OqYzF2DpPzXnK4lIDtKXG34
	 QTF+alCExjaQjXtbW/92XKWtFwXmIGo7TQAn7ghAkVFvG5XwQbvITPSrF8yjMScltaG/x
	 AXzvvJlxgM9/ZjspXoP7k426UzYzV34LgzXqaYg3Dk1tzhVchNZzukTb2oAZOUkNueAYo
	 DNhOnJVCrEjhTl+gVxI5xURhcndyeIhYx9TQGVJ/7RLoD1pL1A4ydwUINe9t2X2jFggg/
	 LDBvUsuIJRQQeAH9tI2LytojmvQiWQ033UGfRJ8wfjXHDBR5MnIaWIGdaMzLk1hG7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fAHS6DEt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920C0606A689;
	Mon, 30 Nov 2026 06:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920C0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fAHS6DEt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU6VRrZ43113307, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796020287; bh=+jN0VcdpvLekZruacmIw0jXDrzU60lSohURpZVwtWFI=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=fAHS6DEtYQHRDJYaO5SMA693dMu8vFv3+12xbVcpaivicg84CA0uNYTZVzWunRt6e
	 Zd6nT9LYWQ76XtrJOfrNa56NtbY2xJSXiFVWyqlhc/N2W7sx10IpgOuXlq5K78DqZp
	 xBt6r6UpapWgN95EhV01Hqir2kz4nAPrvOLRc4ADyD7vEypVeGz3h7jb+4s8U8EQwo
	 3YtmXKrJclT9Fs3wTKqyuq5A4EUBiSEPnJVwawE50aBWQbV0Bc5x2qMM+zhv1l4ld1
	 U95dEV0HR4qet7MwxaBpr3iABmUkEDC64WX53KfL/RPBgwt+O7Fj4SRTZ+rh6SwEbb
	 2pT16CK66oYXA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU6VRrZ43113307
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 14:31:27 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 14:31:28 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 14:31:27 +0800
Received: from fc44.realtek.com.tw (172.22.241.7) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 30 Nov 2026 14:31:27 +0800
From: Chih Kai Hsu <hsu.chih.kai@realtek.com>
To: <davem@davemloft.net>, <kuba@kernel.org>
CC: <netdev@vger.kernel.org>, <nic_swsd@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-usb@vger.kernel.org>,
	<edumazet@google.com>, <bjorn@mork.no>, <pabeni@redhat.com>,
	<hsu.chih.kai@realtek.com>, <andrew+netdev@lunn.ch>, <mail@birger-koblitz.de>
Subject: [PATCH net-next v10 07/12] r8152: accept PLA and USB firmware blocks for RTL8157 and RTL8159
Date: Mon, 30 Nov 2026 14:31:18 +0800
Message-ID: <20261130063123.2408-8-nic_swsd@realtek.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130063123.2408-1-nic_swsd@realtek.com>
References: <20261130063123.2408-1-nic_swsd@realtek.com>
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
Content-Type: text/plain

rtl8152_is_fw_mac_ok() has no RTL_VER_16 or RTL_VER_17 case, so any
RTL_FW_PLA or RTL_FW_USB block in the firmware for these chips fails
the check and the whole image is rejected with "check PLA firmware
failed" or "check USB firmware failed".

Add both versions with the same layout as RTL_VER_14: 16 break points
and USB_BP2_EN as the enable register.

Fixes: a51e171e176c ("r8152: Add firmware upload capability for RTL8157/RTL8159")
Signed-off-by: Chih Kai Hsu <hsu.chih.kai@realtek.com>
---
 drivers/net/usb/r8152.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index 7e553652f97ec..3e16d0f832bc3 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -4904,6 +4904,8 @@ static bool rtl8152_is_fw_mac_ok(struct r8152 *tp, struct fw_mac *mac)
 			max_bp = 8;
 			break;
 		case RTL_VER_14:
+		case RTL_VER_16:
+		case RTL_VER_17:
 			fw_reg = 0xf800;
 			bp_ba_addr = PLA_BP_BA;
 			bp_en_addr = USB_BP2_EN;
@@ -4932,6 +4934,8 @@ static bool rtl8152_is_fw_mac_ok(struct r8152 *tp, struct fw_mac *mac)
 		case RTL_VER_13:
 		case RTL_VER_14:
 		case RTL_VER_15:
+		case RTL_VER_16:
+		case RTL_VER_17:
 			fw_reg = 0xe600;
 			bp_ba_addr = USB_BP_BA;
 			bp_en_addr = USB_BP2_EN;
-- 
2.34.1

