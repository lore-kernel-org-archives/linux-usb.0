Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362527;
	b=zfWTydwltu9AG1T+ghgV8zKihAs9CdDb3/jB9uDFVKR7ZOZ3GuwP2J9JabEhbvMJpdZQ
	 J5QpPHNjvZJabtRJ74j5Qr2FaQ3gMF+CfTq13yU6lTSQq2LJdAkwyfdt7sBG7Fcx3J6E7
	 cHIueJV6OxI+dMiDBJ5YxhhTDr/p7MaldipWyqPWc+ydjMU5JRuf83XBeOYdO9Gc9LIcX
	 iVoChyVuuleSPO+Pwca1vrqPVqYOjU85xQDkJ9J8ENN+vPUwg6sZasBJeiev9P7ZwUlRq
	 +nj1GU8U4VwOBEQO4Lq6X+Zs7mES5GnA51X+CXdwZzwVLBJOahZ/V24NRwdvcFyq/Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7+zYFAf55y+oHlwM5GJE4rASmkE5rp2nE8bzjptISVw=;
	b=eYre1Am9/PwUp5jFk+Ie1bBwS0L965qhLpulajxstoqkn93iTYQr46Ypq6JiDUC73tOU
	 oVI+BjKK+UsYYYRWgjaQZ3y5EZqBf8RpIDZ1sAGUZojc/E8Ew6uUB30Csv/y7oqHkgoby
	 tYuFIOwjUQdFmj+p0NGarj1MRdkuinrpIpfvzfbzy2Cit7LS9RodfMP5CABJQhyOz/lx9
	 JJburWB5/xbM9bnsOEa6GCRVk2NKAPfKwaECtc2MXcuawn+7ZJ/cPlR/NwgS/OT9r5QlK
	 zKrm7/L98rL9qAkpMQCreB6vnr1QJV8B8KxllFJxxD5Q0kgT0T3WdZwsUGzVDLJJzKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaY7espL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8366B606A33E;
	Tue, 15 Dec 2026 19:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaY7espL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362527;
	b=0e3I1hBigGC/6aY607JuP6IXZk+JO+2Za+8HUUQgU63HLQMq87JNW61OyDhopPAvWwjd
	 +5CdOkG+5jg092St4OerLd/TKmGpDmncYWDTmOSP9Sp3yTTj7Ykoh3gOCOmHUZRBcodDl
	 IymWi/jKdYu9OcJxad5elfYiao5bmzY7dyhBaNx3Y47rwcZulBXZE25iTAT/e2p8zNFBc
	 SAAVmFTaoukNnP3dv/vSE8jYPDARs0ZxxfW2poTirPg3AEdD/t0MhFerI6qo4cgoKlBVD
	 gwMG1h1qtIm2SGZQYYtKYEkw7/5WirwYvkjHGBqhryWdLtTJLkGcVYhWx61M5Mi4KQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7+zYFAf55y+oHlwM5GJE4rASmkE5rp2nE8bzjptISVw=;
	b=jO7Lb66+l1is0kfYXMB66WbNXyNIEm8I/DpoQrDsOXgHMlK7n7PzfXVSg9XC78rm4MSD
	 uNB8xKQilkUyTeh+4qAh9OHOHq9JqKvAsj9ue5DtyzV21nSL21nKdaPghWZTtoLu/1c2a
	 mn2xFvws58lHTf+QOBG52DwbxHC9HaDOfc+d+Ctf+0L4aCmSACMUPmUM5CB6ZBW5kPTDw
	 1/L8h4naG3AkS6gRI1wk+reZW0JwnQ88JSAes8SrR5DkQKymPrAlsv6lLWxPp4iaJ+i5u
	 hUhXlguNfoojSuAuqKG0I7lWrT0eWtQJWLLtQbOluCvLSyZQPIOYwCN5TriUvtWitoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBB7C1F0156A;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362527;
	bh=7+zYFAf55y+oHlwM5GJE4rASmkE5rp2nE8bzjptISVw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EaY7espLvyzn6oSjgh7VejQLo09yqUjT643iId9UkIxccIWkRM3+WywidsWY/md/u
	 8vmw7HckrLfHfgm6oxebNeHoZyEGWm4jZzG81ip7b5t2/vvRVFMtcn0iHHEvXrFBKV
	 lCvkowltrmhGEdRoGqQ3dLp7Kg2fzxgR+Lrl3qmGFGiTFfKANynGGYmnmvz7VV2Pc2
	 mr5iA6pZm64SSeaNOy8WTb5sF008KaM+jnk9F3EfzXk1yfkvdgKtuaXR9wpLzHE2mK
	 t5Uh6T5CeK1epAbwFbKdwxjYfHW9J+I/G6TFRHyWGZdKBwKQw3ys4V/jjcc4u3e+8b
	 ya1tiGm1skikw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 586A25431B;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:22:02 +0000
Subject: [PATCH v2 4/4] arm64: dts: rockchip: Make the fault LED the panic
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
Message-Id: <20261215-h64-usb-fault-leds-v2-4-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=741; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=xW4CzyAIw1dw8/zmd9ZyTs4y3EdSbhjcZM0/x2UJfZE=;
 b=kA0DAAoWMpeVi+pfeQMByyZiAGshk1yizo8S0N/TdVqwwn4ETwyF3qc7ARwnXbPTPQnls9EC3
 oh1BAAWCgAdFiEEkMIo2mik1f1PSDfgMpeVi+pfeQMFAmshk1wACgkQMpeVi+pfeQOGuwEA7Etx
 zYKaqHbX2BgYa77GQ0iAquEm8a8FwCp/fE8pCx4BAM9qQnjaVaoNmzRij/0z7n7iezWPcpU5uNJ
 Ss6NMNbEH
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
index f89be11ff0f1..07d27fcd6ec2 100644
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
2.53.0


