Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803579;
	b=X8/Zq/Js3hnDArcgTPVLmBrYpmFKNyOB1ESBg3+ElqKhaZydEkF5ycmFtyQqgSly5ow4
	 WE/rgwR4WpieD1y1BD1G2KL3CxPW2zsJf6kt8NXyk7697fniZWSux4OXV2UiHf+7KhOSY
	 Lswb7Cl+j1EVEZ2VW+sVZW7ycuBkzDnABDAifz7rIpL0dF8XvHBWIw93Qy2+nONfeTiJQ
	 zoZB1gWtzJMn3KAcf7de667oXyafvv2ZAwQEmmz3IcsHkKPO1Wj5+/2ykOjvWYcYA+BlO
	 a5mHeoGMusYr9hq6o39s7Z2GyPQenx4nf4e1TesCDhZUgrJV4pl8ENlGzTEHrnlEFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L9zSJNqum0A6g8P6yD+Ei3oFCYZbiRQEEpxLitE+UpU=;
	b=IFCDRr3dDIhWWnh8K9V6/jHiwjlIhp1S31dPAWEJNjsAQ9L0qMiDxoRABDMIBT736RRk
	 ApYkVtZFdo3XWpk3VwJcBQcbQ3SSFUjwW1tUVy5j3Nicqvk1rL0Tbme28sk35bYgZB9em
	 KK96M/k0uluaG7DxGlz3h/xje6HDAQyUw12SxERH2Pz6cwjc5bURWMonzjkTODFiHMKNt
	 W2yFE/Va0QuVb4NjrULB8FBCEcMdjgTe6vwIJH8Rt/yr2/Y98efA2r2uNNAPbDz+LEDQH
	 khcordoCY9SjR8RVV2I1OS2mnqPkeCInkA5A1iQROCNiz3f1ryYCXQQ0TQg6ngkcyCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3FEYBk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB66A606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 08:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3FEYBk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568E81F0092B;
	Wed,  9 Dec 2026 08:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803579;
	bh=L9zSJNqum0A6g8P6yD+Ei3oFCYZbiRQEEpxLitE+UpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3FEYBk2KmILfRcBd7HkAM/rCuNenvPAkFy6RItpDtyNaabq1ohpHbsFvbessBGEG
	 MVvkMYSKnFwIvu4Jzse6aNh/hOQguXhyWY9F6gHY0B1QummHj8+5PrL4WsKjHP+Sb4
	 hFSaVtK+SePmMg/o9xQMbQtkdgQYT77Wjs4L0dyUE6zIq3O6GfDvAe/z/6LGXVNY6V
	 vZLZ57YzvZqGuUCTPV5m6qsQANj/rmPYo8P/8rhvi5Q5mF1CrFAMAQv65OxJ5TwUwy
	 HkqtPpzLeVi8aqv3cH/foTINGfiVxDNVCAuaUYvRgfNnTuSWiS5SHOqslvWsJofLWY
	 gbT4X9YrkKGLQ==
Message-ID: <sashiko-outbox-258299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: Check for EP0 enable failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Eta Zhou" <stephen.eta.zhou@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
References: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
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
Date: Wed, 09 Dec 2026 08:06:18 +0000

> Occasionally, EP0 initialization may fail, but the subsequent process does
> not check whether the EP0 OUT and EP0 IN endpoints are actually enabled in
> the DALEPENA register.  As a result, the DWC3 controller may still enter
> the running state even though EP0 is not properly enabled, preventing the
> host from completing USB enumeration.  In some cases, retrying the soft
> connect can successfully initialize the endpoints.
>=20
> This change adds an error check to abort the process and return the error
> to the upper layer if EP0 initialization fails, allowing the upper layer
> to take further recovery measures.
>=20
> Fixes: a1383b3537a7 ("usb: dwc3: gadget: Restart DWC3 gadget when enablin=
g pullup")
> Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209075005.1597=
795-1-stephen.eta.zhou@gmail.com?part=3D1
