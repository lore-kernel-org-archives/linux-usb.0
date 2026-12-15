Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363026;
	b=xuYG/xq0xNAJ8/yudzSLiBfvPNoM9l6Cd14HTHZbw97Ev/SfSv+Pw75l4zRPtoOA5m6k
	 JRs1L8w/N1P6tUTdDJqKu0lT3ZCDnhL0dVAwswaM9OXOruAuxHXouyMDIoqamih1AGlYL
	 2GHAGnrp+3uPyRXk+bqdFqMLNrYTuqcBUxBDAv+iNiyU5+TOD0/G0mK+oWTiMdGpzQimu
	 X4Ka6RMut6edDPi+GHqaL+q+wneydf/qLz+wkHO0lALDWoZF7MM+xegTvf7pdIOsms96b
	 rSrHv5xJz6pWsXNUkaWi/bKOfJNXaGgKP6MD2eShYQqc7Z682S8iq1O4HBts1SFf7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qv4czixAQKllXTk5yEIsC/r9hXkdo07xCGIKHt/yKpY=;
	b=R5Qo/+InR2LkJoRrzv9drv8pc8cOrpih5226kur13aUSpvkilUIyAGogW1o1V680HxAE
	 moiGSIvWM1lOtpPwAS+iyvLwCIyKB/ydDBIWziPKBGhnVpXcodXsreYbwYgt6ygg18k5i
	 yjWbWUfqYeWvFwKjyrXf2LGpFZQMKH+IwWGnzyhvsjlOcxksuZShCKWylRzVKDEh15X+n
	 DIYFN2CSN9jiv6ABf09232rPk4lzBGIC9qqUdjWk/bHDnGs4cad1fp0pUkKGVjHSUYJdH
	 nmqeRayHtCRW8ijzNXfxs0ehW67WDff10aEh62h1GzHDqjZfkNHFe7YXwfgECVCQrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwTj3cp7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C30606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 19:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwTj3cp7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E591F00936;
	Tue, 15 Dec 2026 19:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363026;
	bh=Qv4czixAQKllXTk5yEIsC/r9hXkdo07xCGIKHt/yKpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lwTj3cp7b1hrxN8KuPLVSJcfF7xyKTdJqwVR8AbOYaSRvTdooPqwdchJADlwEcEnM
	 TFQqNRk/25gCgWVvQ23EplM3r9eaNs9OD0LkGW3ZxmF/RqQ4/xpVHKiAe5d7aBlXgs
	 iOVHY2Dn1wwNfFQ5SjntPQI5VPnVkjMwl1PJzmegnCyNa/5TGC94lhSp4MUi/pxGpL
	 8G6sULhMQUBL0Ff7jG4cMi0HeSvySIOu7N3QS1r6iaM/VsesNG1/oFdbn2w2i5slDC
	 oW7O/lBusUhhnLRfCaI69830khL/pkO5pImxQhPoj1VT+Xi3ungw+Ifyh8dKumrQro
	 Ip0/Af0VAGEfw==
Message-ID: <sashiko-outbox-271338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] Fix the USB hub description on Kobol Helios64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:30:22 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-h64-usb-fa=
ult-leds-v2-0-2ec9f8eb7b14@iav.lv
