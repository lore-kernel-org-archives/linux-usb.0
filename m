Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216897;
	b=ud0zMPRi/P3ymSs6HDl0ppV2mib/OVtkvMOosIdAV8qVHeE8hYM9+y8ToOOtPPk2zrC5
	 weClzjKvLaPdpDfFLqNhFU9ZwY/J+mLglV6DRIfWMnUAuoZPw79SHHNQSiPgf0yJqzX+0
	 Ygxm7788WTrW/FCH+q/iltvw7X28+95hS1vQfAqDg5Ne7XKXFhQTnU+mGWPozFdneM+hA
	 FR2CZwKyXpSm3FQKp/Eb6tixIIgocQun5lFV/GEyPlv/TPc+fqZCpgWtziGd+39L+gx0x
	 dl+y6Q1MZIVxZzcR3tk9ePwCUR/2Wznop5bF+jtl+t3qVpgVn/0bX66ly6fA+uPwmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4XSqmQC0H4Y+Nn0rQgVtyRfUcxLTT35y46SMM6pf/d4=;
	b=cDUcpfR2t6C0qeQo28HsJrGZIxcce2z1Z0yawn+4f81MV7nuY/zPLW026m5i7dsv2s7O
	 EmcPYu2RIN3XBRAffPil+cpxlovstyu16weJR7HwoEhBXkI51eVqb8SfEI9E2oFJHmObi
	 DR4yqU6cy0EFoWoH+TvafCHv7N2mEx30DoXzYGJvUKJVLwesodBQhK6AC+HaXKPshuNVN
	 1/JTDE8oOdmeb085XFoSACTqvYaszcPkHjOt4+pWHX/qcI4B8q0nvOg40J1wkf+kfTj1z
	 SZbtE1aL4ZJDqbpxwEp4KZeh/xoGz91D4PFuVcIBMqSEQPA8fVFQpfzob6EFVAmbLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSfLcKZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01E4606A338
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 13:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSfLcKZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A41D1F0089C;
	Wed,  2 Dec 2026 13:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216897;
	bh=4XSqmQC0H4Y+Nn0rQgVtyRfUcxLTT35y46SMM6pf/d4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSfLcKZSOXZt9Qp2n0sASxI5TbqTKyHyGnps3WiJGI9QGMO0DXUX79zD2Ly35ATDh
	 zJHh7UCRg4r24QrtN6ZHhun9iUwVK7XSlTxyqaAW+cSjsMwU6E0B1/MjLJQR9jUjHy
	 H7fw4SK67ZevSRcrUs62W5YjRUWO8pvBDD915yHIjorcJExtNRsWSh+6CXkK+9uNyb
	 nuQHT3JUjFlMTSckzxaDujD186B5zV2T5v6lWqLAIAKCJvibFs+8YOq6IEpOU7bFdg
	 C1hEKp001wSDEj6v2HPJKU74w+3QwCvaC7eWrOpm77ydcVm9x3UqEWFpaRGYLXN3DH
	 KInVgjem1NCag==
Message-ID: <sashiko-outbox-245843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] Add USB support for Mediatek MT8189 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:08:17 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("dt-bindings: usb: mtu3: Add support for MT8189 SoC"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-mt8189-add=
-usb-support-v1-0-5749ab20ec84@collabora.com
