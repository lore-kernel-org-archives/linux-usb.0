Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469899;
	b=wqy87Tlajh7quRM5r21fdKepmDVbUT6eeEI3IpF3wtWMuTAQ1HzB+R8h6HGiEoY9YQy/
	 vPV/NH08i42/SuimJcewir0UQzIF9ru37DZmi/Ca9/cK1YFAGedNOUZ6lpmrQibglzqF4
	 WNxktebIOKHWGttKUgqv7pndn2j4pCLwHk8Wd5vxAnGAlWgots7mgCiVv6h+G1RdWoXhq
	 c6BryyT3XyipkbnXlP+H892QGehLy6LmBtpd/m+ecGZTF6xtffM0zfwscvKvp+/x7PIii
	 Hh69NE0HmCvfpKAVgUSGzsFL2NIEtHd6eBuPeH6Ay25VUpM8RSxV2mHL9jOVtEUYZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WlSRc/7mpvf+QvAmORkM9+QrKWDNeMlzGmFLSOZYGRk=;
	b=e5kY5LSe0h0Kp+bp9NBepC8GWP1YQjdS73vXE8M0NdFTARxh7ygulkY0BJ16oha7V/09
	 DsRnNhUxn1qBj+lK9aDSy8ZK3I6y1HdmUeoxjjNqKcpJJtNXfmz/2WBTB6JspXiP44n0K
	 a3Ukue8ltif0Ap70cB0RHnLfUAQho8oXu+F1rQK929MWCp7h54o78hTAfA+zekjenuRDs
	 D5IGMy4fbM1VL/Y3TwVGQd7sl+7N/ML4dlAB9lGsdq8VeiZTe16vcxZr21WElwmMfCATW
	 yeI03jzWIj7NXuGbromzPBZ5R+0UhmL0JI4gil2scjtqYyUs7oVpmYlEzpWeWD05CMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfyP9kxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7906E606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 11:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfyP9kxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72561F0092B;
	Sat,  5 Dec 2026 11:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796469898;
	bh=WlSRc/7mpvf+QvAmORkM9+QrKWDNeMlzGmFLSOZYGRk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RfyP9kxzDiKQLLvnC+GBomxFeNYyBRdLhDpwFOSCNRCcryVuPWbPrdvidakf2KLcH
	 ukyNYgjYnVNyyC/syG/EsqsGE5b2NbMEfprXafdXcO0sdHnhsjlTI6c+LnF9nzn1yD
	 xk4uwIremjD5NFJLBrtdJQdK6NPcryjQX4yH9KVrdOhSke2Bw6wihy0iV9aZ1LOa2x
	 o4qhqErpR3KKq9jdNuALeLGCQoppzz7w1d76VbN1+VRkudLfu/Nt0H0vxqvxevnrm4
	 M+V1/72g4Mo22vDd8ZMC6iC2uOsEETBagoHLXbmOpBM1nYgFea4BQUIESFfKxCNWKS
	 p9tyCTSDILaoA==
Message-ID: <sashiko-outbox-251467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] usb: gadget: f_uac1/f_uac2: fix descriptor
 leaks, NULL deref and bind race with multiple instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261205110831.204588-1-vineet789thakran@gmail.com>
References: <20261205110831.204588-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 11:24:58 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("usb: gadget: f_uac1: fix feature unit and AC header..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205110831.2045=
88-1-vineet789thakran@gmail.com
