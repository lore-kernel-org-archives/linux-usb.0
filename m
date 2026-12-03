Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331064;
	b=K66cNhvkCdY3aAklK3a4GcL52H5hDi+9qRuBBNED5lEU4NFSdS3DfySo4UeXcmnrc1il
	 2gEJ90N5YFB6/+5YoNyDAetzw0vIHTMoQRym5eGvX+VqeQkZjMACzxO25mAcnVF8Ze3M3
	 6odDMsrGFtsBYb2SC3mLR27wDqE/XeHvOMDZJwpCOzj6MEHMZTe6lnxvsvGGKyKjycJw1
	 sjb16k8NAIN+rQxrsKDT9UNC0rWL08PyOKQUB2EPDWpBodAlUvKo3OL7ApuWyl73H7+Wk
	 6PwRExE4I2doY/v82kJjBXaCLps7lmWuNvvSf7pUh7ikMyyWyQWcPXA+MSrQ4B7aBQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=;
	b=lMSaKXHDQ9lLH/Bw5lirrKRiTsYV4Hs2FiMHZYDrnczFFXyQWvEFEh/YJ+SHQm7RbGiZ
	 x8HQnIpsmHuZEspJLf5JadJwK8L0AT0IZdXZOQRL9nYAtLxwv793vFH+U/L5V79fHsZ/D
	 kl6odM3eTfDGUFJlB0FfK/xTYrVGFXeP/eE9cznVWZcQEbkrwMBtA9xo7OnduG4Z8v8Vc
	 3ZF/sgpV0slg+BlTsx9Ftv/lnOZ9d5OxBGuh8KwjsVqYHepaycuVMjjCcsZVG2bi4Qlou
	 wV8TXQT2zhtYx/wzL8PJ9YqxTdEu74aBBqSgHM+HiIX6Wb2cVsVdy4ZA20sNaUpwfIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZitMuTo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A537606A686;
	Thu,  3 Dec 2026 20:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZitMuTo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331064;
	b=oW1xYXSH8e0vdkynQ5Zs1cMeRnBITwW4ZlxX1uKj6cQNYDN+FztwOjw1r+J78GfqRdJJ
	 Ff2ZLzAkq1fWCL876E/Lux+IXOU+wGh/hc1U987wu0D1HOMDVkkFPtdxdrIF+/cSU29Ws
	 IoeiY2veqHqzvX6D3dxRdLyKULm2plRP9P4eIkfj4H3vVK2AKEThvWuaI3ehjhgsEh226
	 qofSKWiSQR9g1L77iWHaBZUQIk9Fs3mYNPLHEGse9czH5YrD/9N9e9P+ZpyDs6/nGtIHM
	 3z2ksMNy3eVljj00aMuBqAY55Obt4yBebHHniR3LhoJAJM1Q/cWlHm6vhpDH41cNZTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=;
	b=uwM5BLBE4nt+1xZk6wKqjqME6l1ZwuzlEnAP4hmvhtmd+9K45YLvwawBBHjpqULSfDd2
	 9/Au/RUM9AeDogcnRQVcffvuByL3ZZa1B35ANQTiQ2UvVrW+BpioeUyEHowK2b8i8+4Pw
	 1euyH3tpEaYRiKmhLVLCMwd85JJ1HCuZNGOQQGb4MbkzhHF79v04pkHc5AS14ACgnjDQj
	 mU6TFrGZ/Ju8zDrre4vYMDjLLL0FqARyTKCcai4g2MijmoX3FqoWnulGYWJsU6s2RyCEu
	 03EMvMheoIh0gIXRCUU56Vo1466owQZhoB6LV/L3ZxY3EjeHsWmmFB3hH/c1mc1qqAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD77F1F0092C;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331064;
	bh=VYwq90CDajqzPhT6x+lLMy9MFF4c5ScUYo1l39bTh/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NZitMuTocWy9C2a6thCifHIFVb9GfaqN98KbIozFAGOV2LhKK7Wom+CgJINvkqYz/
	 xxDI9ZXUy9rlU0FVAvo6Oxz9BkACRwl8MbbHcZ8iRxuUwDIK4tOz4Xjh5oWFiw+J0l
	 6gOYtDWv70j1uxV0Mh5voBc77atMeyQJ8IymC+tKDs3Wisv1mU/s1b8rwuDUGRaIYn
	 8NHS2w3b1OfOJaH2pTwPHxVME8F1rJX4rUMLJpxCuu5LOlYNqjE2ZUraRRLD8cKA1c
	 0QeZqvc+UrkWFDtr7/U2KQ7gXv8rKHIeh2zBxnqa7f1UmnCw+wkbvFVtHZ8ZbGUues
	 +fEIDeScqDhvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D1504FB06;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:51:02 +0000
Subject: [PATCH 4/4] arm64: dts: rockchip: Make the fault LED the panic
 indicator on Kobol Helios64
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
Message-Id: <20261203-h64-usb-fault-leds-v1-4-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=741; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=5PHVKNqjb6T5u+zAwD4xk77nE9psKYtCYGpd98d3SJk=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC10z5fsp2f/qqYhF+K0LqlsDZ2SvO6+nP0y3nerRP6
 86dhm+TO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEFv1jZLi1pzmed86LFYd9
 on7H6HQU/FV29ulj2BB4+ey0+zO93lxl+F8sI1j4yU1K7bT4Vlf5Bp650/Svbl85cQ7/9+VnJnd
 0NfMCAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

The red fault LED has no trigger. Mark it as the panic indicator, so it
blinks when the kernel panics.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
index 64b7a3ed7c75..15bd5bb384f8 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-kobol-helios64.dts
@@ -143,6 +143,7 @@ led-1 {
 			label = "helios64:red:fault";
 			gpios = <&gpio0 RK_PB5 GPIO_ACTIVE_HIGH>;
 			default-state = "keep";
+			panic-indicator;
 		};
 
 		led-2 {

-- 
2.43.0


