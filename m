Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572310;
	b=rGrX+U1aPKZTLDd2GOBrRubVvm5pIonc7yy4YczJhPjA5AZWbpXZwAUa8E7mkk6MysHM
	 /dRfGmS1XjiT/VWpWI1jpS0AZ9vi2EgE7IyokGrqMCpjmzBhM0L7E4Ca+wQ0c3I0VZSsk
	 aaADXlMc26Kj2Cik1y4tLsDTF0HuLTQunEZlTA0+wKhTZUyzipkb8DURprT2RjFhmTaHX
	 +aaAAxA1cQdG/8P92K2T6TkKw14QDFlqzXmFC5GceolcoFc/X5mNtRrUnrXbHvhwVLgbq
	 0q8ca+deC7krPNkfWrIxFI3xbkvjbLJW41h74/0WqUG/KEwwKn5ZF4zkEY63V2iUddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572310;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=w+414SjGCEgpunw0FhlqSVD8ubsFXGrL1dDxOoIedqc=;
	b=Zf3e2/Lv/exSa6DQps4MkqBQ4VTptlpMc8sxpWCZFHnzLVCz/Uk6IVo3d8vb85Rrq+0U
	 1QqtAFhrAdMNHieqhAZgpwcet1FGR0RxIxevrY1/SRJB0N6n1MBJ3EP9gm3bi6/cc15tT
	 ffKCSYUwM5vn6VsuxuyJt/A2UXdk0mKGdriqXKUDnNrMmD5gGlQUja0bYFJpeji+RqNl2
	 llW+oYltO0ffYPuRxas5i3SQjuctU1y67h6zLbdGHmzEqB5SWn1Jukm6jOR/7PGSR6/8P
	 fvUCG3IhGgTzFS+KaNSC99nTlGh8eTUa7LGyVMULyzY5oYvRjz74KnmmQ2HoQgAkPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q1zbJnuf;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7EB606A32E;
	Fri, 18 Dec 2026 05:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q1zbJnuf
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI5brYpB2271114, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797572273; bh=w+414SjGCEgpunw0FhlqSVD8ubsFXGrL1dDxOoIedqc=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=Q1zbJnuf8pIWn0Twoj4hHe6pRqigbfcK7uh2XTLbjqipmN5HWS+d4zFdj45KzTNQ/
	 96/hsuvUbc9tVS0ZDpC9mCYwnHr6k0HuYH/SQ0mFedddoJxjD43kmDDRxdxBBOaeS8
	 fDSSB4SdSwKFGZ/C2X1Wr/5yztPoJrv42+N8dMJHJ/pjzn1zgkAgKb8Yu/b6LQJE18
	 iLcvrabcY7ppW0SzUXHU8ICv748e6ZFxCXUW8MFCsHEyAe/kJBPBg65prAaWJiKqYk
	 IYJEPryJpMD9ncYK2HX5mSMyNNToJC50eQHeXVnRckptdp2OyB10ZSIzc649BO073q
	 ZK2uiP0pSahjA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI5brYpB2271114
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 13:37:53 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:37:53 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:37:52 +0800
Received: from fc44.realtek.com.tw (172.22.241.7) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:37:52 +0800
From: Chih Kai Hsu <hsu.chih.kai@realtek.com>
To: <davem@davemloft.net>, <kuba@kernel.org>
CC: <netdev@vger.kernel.org>, <nic_swsd@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-usb@vger.kernel.org>,
	<edumazet@google.com>, <bjorn@mork.no>, <pabeni@redhat.com>,
	<hsu.chih.kai@realtek.com>, <andrew+netdev@lunn.ch>, <mail@birger-koblitz.de>
Subject: [PATCH net-next v12 07/12] r8152: accept PLA and USB firmware blocks for RTL8157 and RTL8159
Date: Fri, 18 Dec 2026 13:37:44 +0800
Message-ID: <20261218053749.45769-8-nic_swsd@realtek.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218053749.45769-1-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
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
index b2c41dd04629e..4da26472af9ac 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -4905,6 +4905,8 @@ static bool rtl8152_is_fw_mac_ok(struct r8152 *tp, struct fw_mac *mac)
 			max_bp = 8;
 			break;
 		case RTL_VER_14:
+		case RTL_VER_16:
+		case RTL_VER_17:
 			fw_reg = 0xf800;
 			bp_ba_addr = PLA_BP_BA;
 			bp_en_addr = USB_BP2_EN;
@@ -4933,6 +4935,8 @@ static bool rtl8152_is_fw_mac_ok(struct r8152 *tp, struct fw_mac *mac)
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

