Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044635;
	b=mMtdnySexcGFAYDUtQBdLxJ9xfCncSh6Sq413LbBJ2IC95Q758WxprAg393f3fKMeLuA
	 sL9kcXri0iKSJN44rqbNWQjD3Low0AOic8BQNnHn5w1YfHBYoYZSOQrdPvSG9MpJcznt4
	 hyuSpOTaZmqwyos0ijympSV5tEMd79ZvotY6nwa95K4BO9Z8YIy0kQ4+vQGE2UCb5G/7Y
	 zdqjowAkE+JZMLFUGpN9bdH9vhZW1SOxJM3ldjevQ3cFm5mymjZIfQ52k7Njk3y4+Inqu
	 yZ0fQebe9g4H8MnvvAg/KBWACl4UgAyJpzAkTWn3PYvO5zglmixh0PngXduDRjWOHJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NhlEXxFkcMHoXAHC9avG+rZTGtE0jxzdZj9LDR/3uoM=;
	b=XhWVkZ+JmB6QAGQIywO9oS33EReqjrvyB0W7weGYPL69VAIuaZEQH+weHnB59iFPB38z
	 c3Wd9RAzs9Uoe/bCV+u2MReJcPWRKow2v3UEDGugT2H93rK1eJzEoF8vHyEMc/CugcVKT
	 gnWlhbKZ6B5wjlZfMUbjCIeyUeQPX0dUNqSz9EC54MfKr5sxqlzDoVdvfwZG7iHcd+bow
	 N/1fhIDaihAqvK//phsje28ql9N6/hDw/7J3E7GjomZWwKOta5PscUsmgezGG0KqZL4U8
	 wk2FZuA5AGdwfPI4fSyGBOFw0ft6fcYuVuSrv7mwVXWSyAYMu9LvMYtQuV5mygCTw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK3TwsdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2C0606A320
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK3TwsdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E1F1F00897;
	Mon, 30 Nov 2026 13:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044635;
	bh=NhlEXxFkcMHoXAHC9avG+rZTGtE0jxzdZj9LDR/3uoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TK3TwsdHcbAAQxcScou5x5LvyQcl6p4FIsCLeA93uONlWrxq0bCTaL1NIJSVhvD9x
	 4IHtIr8y9RqVHnqyVur+TTr7efmkz9MPFhn8qOqGC80662pvpAji74Mro/yRiR5OQB
	 dMKRGlQW+z4VQZFpNiSwIMpNsjUJQN4ehDFODXyBAPNKnepionme561qcnurTXEg9T
	 fPV4sXOscrtNERbSfNQIkB91e4h95WThta4PtfOyLMUqlUaEkRTeWhnSjrN9fvRXML
	 w6Gxljyi/Gs1fUFM+CzOwXIWuamKd9OdTvi3Nj0FpQT74oIKGW2gLDuisTF+MgIQ/3
	 JFwjdc9T+jW1Q==
Message-ID: <sashiko-outbox-241184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: udc: renesas_usb3: disable runtime PM on
 probe error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130131012.2347007-1-congnt264@gmail.com>
References: <20261130131012.2347007-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:17:14 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> renesas_usb3_probe() calls pm_runtime_enable() before
> usb_add_gadget_udc(). If usb_add_gadget_udc() or device_create_file()
> fails, probe returns without calling pm_runtime_disable(), so the
> enable stays unbalanced and a later probe of the device can warn.
>=20
> Call pm_runtime_disable() at err_reset, as renesas_usb3_remove() does.
>=20
> Fixes: d998844016b2 ("usb: gadget: udc: renesas_usb3: should call pm_runt=
ime_enable() before add udc")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130131012.2347=
007-1-congnt264@gmail.com?part=3D1
