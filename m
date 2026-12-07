Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660691;
	b=Z4VlkAw0SNrz92RhuqAW+/FsVmuJHOGnP1fwApdvgf/4OpiGQ6JGzcsiHxHTuxkWtVhL
	 Db46wBdEud8FGZdQV9ZLWY23mhpGBtnkWrrC3ExwztYYw6YY8NSa8m58qxCalZqNgeGPs
	 9suqOqUr4t3lJFcNOqSTrhuF54XHUAdjmTW8CTYE6Mm6ljFjs//oaSpIjPqKQZjKLxxrs
	 LT7j+GOoTnyzM0XrnbBpJGOeH7ilkv7tR+j7PnADyFBcV691s6fG9LO0YzMsQjtw0SYti
	 28WzAmcWzEwzVAr3GuOx4ck8cSzy4nHD6u6yW3/xVXdlS2G7vs6mqOlPZN4ckddjnsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dMbNWlYFIjspJ+EtHf27Tqi9AYutGiD/N6Igoo1y9Mk=;
	b=2FZUGx5tuW21nZL12PopFUNmmfCN9YaWEvSFcHrP7NgXBVS9sWf0d0P6K5MU1LTZIzQW
	 OuW9VVcTDpCpODH98wlttfjSFkWoqxv6aH+oMAO9oCFRpE7LNjzez3xOkEJA7CExJheP2
	 wVq9ie0pQ6LQOzaayk7cCP8XnULYhXhHj3EfiKzDmSyxuWbwjh22tmP0ZOCCoWd6JfKAs
	 QzQ72Gbc2a3D4Q/32F1fYHT3Si3VAgvSpJUVNbU0GjLZr5/rXVYYt/MzI1JqnvuRFJv5x
	 dVv4AeWeEU9qXwgeZ30WPsFd7kzqzs14hmcbHXDmkBHr+ylL5sb9kpsYtILcAHQovFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Heyd9/C6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E9E606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 16:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Heyd9/C6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8EB1F00936;
	Mon,  7 Dec 2026 16:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660690;
	bh=dMbNWlYFIjspJ+EtHf27Tqi9AYutGiD/N6Igoo1y9Mk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Heyd9/C6vuYG7WmxbZFYNRkmHt0BwdJ1KnJ03jVq1cSobYwhSkly3hLy9yDxxz3fX
	 ck6eN9Vl0yGpbVY7R4lPQLSCTfn3gNopX0XYXDS3l+vNsKxuFE5qFKzu4nA1YMcLEn
	 GVcWLio24yZ+C3QnzAfdIANvkW9dJbOtr9/8zEaH6FnbgOFYJewvvc8obG0zOiWZzB
	 ew4ZHuGMXNgfgF09pfgLdekprVwn8IUJm0zlsi5n4mFPLviUdW/L71FR63UvXkKk6p
	 daxmDcRLKW5rm+GsPxP1QtNiTI0CHWdCj1Gz+XqiUqNEpkziSxSYaz2BUbWkISqYXK
	 CYZXlh7cWlfHQ==
Message-ID: <sashiko-outbox-254464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: musb: mediatek: Release the usb_phy before
 unregistering it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Ferrari" <loreferro01@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207152217.23218-1-loreferro01@gmail.com>
References: <20261207152217.23218-1-loreferro01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:24:50 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> mtk_musb_probe() creates a usb_phy_generic device and takes a reference
> to it with devm_usb_get_phy(). On removal, and on the probe error paths,
> the device is unregistered before the reference is dropped:
>=20
> 1. mtk_musb_remove() unregisters the usb_phy_generic device, which
>    frees its struct usb_phy.
> 2. devres then calls devm_usb_phy_release(), and usb_put_phy() reads
>    the freed usb_phy: use-after-free, then a NULL pointer dereference.
>=20
> Reproduced in QEMU with KASAN and a test module that registers and
> unbinds a device laid out like mtk_musb_probe()/mtk_musb_remove():
>=20
>   BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0xfa/0x110
>   Read of size 8 at addr ffff888009c9c038 by task sh/81
>   Call Trace:
> [ ... ]
> Cc: stable@vger.kernel.org
> Reported-by: Rajan Yadav <rajanyadav0307@gmail.com>
> Link: https://lore.kernel.org/all/20261110-musb-sunxi-unbind-v1-0-d821584=
fc4a4@gmail.com/
> Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207152217.2321=
8-1-loreferro01@gmail.com?part=3D1
