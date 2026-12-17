Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466517;
	b=oJnVQKt5OOrj7FhMcLNergM6dykIM2u99wtYcP6HXguX0wkMyT8imPReEIbwFtI67k0a
	 o6EcCeAL+L0gCbZE4hZMW/8aO6rb4GPsZ/m454PCgMyccJYzQVMbW9TN90pTo8KABVRZD
	 h8uuuv4rwsA8qrDMtgmuosvjOvQGldtLgJkZaN0WZb6iJTMStai8f5ApfyRCHp2+hJh88
	 mNUEO+zc2ADdqFcWu+v+6t/gwU1lGIAmk89J3b7i2BJCAh/nraPdduQrcKiDnxzL0GuMH
	 whBXHFSp4OQz73Vpazj9DVzUPBntvQpD2w4Wp1uSxEqT7PaIh1gERPKtA/5GZyYf1xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jIpuwNofd/TDgIy5SPn3tq0XCyFVNwcF2Hjxy6kuDSQ=;
	b=q7pCet06bjHvsUX2KXpBN8WcdllS8Nw6RBZl0kuA37S6Ggg5QVHiPKH3SuXIye26sgoe
	 9pUR07XxTLr1B4xZ/eEOu+VezTD8xE1QuXdKL12qmAVtErIGNciYyySmTpyZParTg9tpt
	 IFfNt+FAUcpKbZWU2IkViOzMBZFUkY6aejiGbzxX+hROHHuFNMLl40+Vgp4I5QTtn3eRc
	 h7nPSc4kSDfS23/dVcjrjiR1XW0bNYceEAYFP9NXaADcVYCwUh1L88RaqiMJnd/ZKB33V
	 e4B8AZaCnDHiGGzgiOQ/TXNRKvlOC0LR+q790p0bzQTzLAT+4e60LkjaiLjDMs380kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cnjG6+/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D701606A320;
	Thu, 17 Dec 2026 00:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnjG6+/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6051F01564;
	Thu, 17 Dec 2026 00:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466516;
	bh=jIpuwNofd/TDgIy5SPn3tq0XCyFVNwcF2Hjxy6kuDSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cnjG6+/XOAwVafbvmH+PgaOXJO1p2SF3y6rkejCteBczdO1+1d47PrGCObzeUtaXy
	 47yhSjgff2tYAwmoHjY36XQ5FJ4e55iEXzYkpKuCe2kVOfOD/6JSghgMyxceS3VC1M
	 sGi5dCosgIenmzEnt5n3ibcyCiLra/H8pXyOhFyjnI+T9ZCWN+AJuWW/8UJCQLufok
	 Xtwcpvp4pufZw5jqIASjnWLYM6WBTCoht5Xjt1MvdxQJ3e1Gf+yFfuk3PIIfMZRSEh
	 MEClFJ54j+SeTzx8DMeOs9zn+lVrZjqhrovcU7xqR4SF5Eh0EFQst7Q17ub/PNcQ3o
	 bVTyf67pAl2FA==
Message-ID: <sashiko-outbox-274207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Virag" <virag.david003@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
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
Date: Thu, 17 Dec 2026 00:15:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: exynos-dwc3: dropped v3 enum merge duplicates
  fallback
--

commit f6965143c84d2c8814097de760269d00498524da
Author: David Virag <virag.david003@gmail.com>

dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support

This commit documents the samsung,exynos7885-dwusb3 compatible string
with the samsung,exynos850-dwusb3 fallback in the Exynos DWC3 binding
schema.

> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.ya=
ml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> index 8af0143c3e471..f62e3ed822578 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
>        - items:
>            - const: samsung,exynos8890-dwusb3
>            - const: samsung,exynos7-dwusb3
> +      - items:
> +          - const: samsung,exynos7885-dwusb3
> +          - const: samsung,exynos850-dwusb3
>        - items:
>            - const: samsung,exynos990-dwusb3
>            - const: samsung,exynos850-dwusb3

[Severity: Low]
Was the v3 enum change accidentally dropped when splitting this patch out
for v4?

The v3 changelog says samsung,exynos7885-dwusb3 and
samsung,exynos990-dwusb3 were merged into an enum sharing the
samsung,exynos850-dwusb3 fallback, and v4 adds a Reviewed-by tag.

This diff instead duplicates the samsung,exynos850-dwusb3 fallback in a
separate items block, leaving both the changelog and the carried
Reviewed-by tag inconsistent with the submitted patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000926.2255=
516-1-virag.david003@gmail.com?part=3D1
