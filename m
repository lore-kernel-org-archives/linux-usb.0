Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714663;
	b=g6ilXbGdqivVAzvxKfgR0hWuxr0ENWK6gTeVqHE2wCvomsBLH4h/3aiuqVTn6tA34VIc
	 7TQjTOFiOtAwxqKMQv6nrPdbIDmfuofIDDFJrZPXNc51RkuXYJ4QoDfQ6paA5ygtqQm3v
	 WzK9a7gUQluAmayzmWN5eBm3eenu4ZIzFsKvpNdlbWqDoY5vqcsa3qfjWt7bg+zDX6lxe
	 OeK+FjcT7DXX96JuxOxwZwkSxH3D6GUQCGvvdIeBNCZc6GVaQCddzRV+SLWfCAkNKiNlG
	 WQNXYmtsui+B89GRzUVpaVMd70VkbKTgGaWEy93YzDbW2r1ITNkZiemfcJqTAVWQOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714663;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=+jN0VcdpvLekZruacmIw0jXDrzU60lSohURpZVwtWFI=;
	b=3/BUmvOs71fGmj6GQV5be/5pzSLKf8ambmqW7F3h5nJ6H+5w5rZ/Q2aJAoMCduVBILok
	 x+8ZdTYYmCHeunOg/rR9ooqwgRYGFH7poRHFT1JMPJNPskdI67qOYZZdbubWwso0B4jyy
	 /0AVHT9yG4AiQuD4SnG5SFAYhWLPy/ji4AR+iydkTg/TZo42J0IlAAM9+9B7BHP+i6LN4
	 4ctRcgYoJFgIQZAc1F/RCleUeG9uJA5SjVhFBR8H4u4ZaHD7cSk2qgUbBf3olgBvVL7Im
	 G/hNCC43hs4KRA/Zgb+T7IlM+VivCnL8RBNxKR3CJBASXQHh3EJ4dLaoMGODeudBOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FXZhFoyJ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3665606A689;
	Tue,  8 Dec 2026 07:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3665606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=FXZhFoyJ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B87Nl1X21635392, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796714627; bh=+jN0VcdpvLekZruacmIw0jXDrzU60lSohURpZVwtWFI=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=FXZhFoyJ3aOD7eTpaB1MOWX4MDcf3lA/YU2DuRPxQzQzeaLqlMxyFaMiwnijBktTb
	 ZkRIPmy93T39ruCzH89IynjRyfsB7hb8DdFPffWIoBWZxssnQy5nvbjqSGHlhFcwPw
	 bs47oEk+pxHp7daU/CV3wbDGZHJUIaPJKihACW2crPejXkNCiLG0bmpYxRtwwWSFq8
	 g7010YPSHuvPxB25zVaiVlAs2TrGJ+8aVVgCGCNzFPCyPv5JFwyO+htUOvydF5ouzq
	 XT3IB2XtxaCizyNVjbo/0OqC9ln7ORtXSNDl0x/neznJp9N545BKgbIQ8MbRq0VAVq
	 LWu6rZpu9sZ+A==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B87Nl1X21635392
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 15:23:47 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:23:46 +0800
Received: from fc44.realtek.com.tw (172.22.241.7) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 15:23:46 +0800
From: Chih Kai Hsu <hsu.chih.kai@realtek.com>
To: <davem@davemloft.net>, <kuba@kernel.org>
CC: <netdev@vger.kernel.org>, <nic_swsd@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-usb@vger.kernel.org>,
	<edumazet@google.com>, <bjorn@mork.no>, <pabeni@redhat.com>,
	<hsu.chih.kai@realtek.com>, <andrew+netdev@lunn.ch>, <mail@birger-koblitz.de>
Subject: [PATCH net-next v11 07/12] r8152: accept PLA and USB firmware blocks for RTL8157 and RTL8159
Date: Tue, 8 Dec 2026 15:23:38 +0800
Message-ID: <20261208072343.2411-8-nic_swsd@realtek.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208072343.2411-1-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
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

