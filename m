Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027679;
	b=KfyZorooDsU67jV1D/DcQdVTFqglWZYgV463HdwjAZzkzCN24HPK77jsttEQ/BGYHh7c
	 +tWrzxgMmnsTH2FfoLtC1qBN7BPDmPmBG5O4lqM+TSUe1XdhCOjAZMezufDc7upyrxOHY
	 yOq65+89MBwz5WVZyyZLMKaJ51nLmAkUtNYNWAusQHkB87h+BQcps7gvKlvrIFA2jM0Gk
	 kjoC3L2lmLjLQhfiM0K0EVl2i9MpilR9HjP/2eMahUPLMbmiuF4XAiZligANy5WWNjRuD
	 U63EmyFyKx9N5ioIW8e+2rv20Tf0VksL4XFhSzHlMag+jEunr5KexyGKy8Uez+Sb4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x/LjUAwjLmVemAZ4xYd021nL+DvDq3jx2ztyrAcgIYY=;
	b=EzYDE0M6a4NArwa2gbt+vfq4I3sMdqvytFtoLPpoEdeeFaiufW/if1WbEfYpETA94+TY
	 mz1kXbBDl4KA7lLN5xZgfB4aDBNbN0eGIOJN0cIVkBow6PLLDj5cuvVvL6ZQ4NilR5AeE
	 n/M1Dr29RF0rg1S6Y8Tql6FNIpcnEc/IGIhXWjVdw0908GotsAGcER4nVULnFZVmcod2d
	 EVVQQvRHEmpu1JgRyhFaWkkrOd27n5BnL9C1q7wHGYsGWXAdxV41uXJjZ9FvS6vl32gPV
	 riKL94JREdyIcEdrf3zp8uVnFp6gEOgYg/gPNZ1wfTkso2dSxUkMs7s8FDZIUMj9B2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsZ0HG6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA54606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsZ0HG6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CB41F000D9;
	Wed, 23 Dec 2026 12:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027679;
	bh=x/LjUAwjLmVemAZ4xYd021nL+DvDq3jx2ztyrAcgIYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsZ0HG6fAlSTObJRC63sJI5J6cPlUGAXiIY9lhafEf9fYC9LGQaqREBpvT+90dDhE
	 CICF9qU8aWtDU1LBvNrV6Fwv1IG6CGAFAw5dixl4sEXeiIDwREgSDmB48L3QAR68Bv
	 uAzUW6pl/mNXrE+tKhaB3+lGZ/ej4+aL5+Qp8QwwNNPkf1wnmFkzamdDnqqlDY41qX
	 RkJnaDbFFrfcds27xRT3M74VgA/HpEQbtFHqmUdae4aSiNZv6uIUfTSmz1KfJ6QMfv
	 +AwNPLD2rawotg+JcklOGHACrQtRBQn1ZaZMM9FtQ6Bb9SEuJBYt3SCGjbI8t0h7uu
	 L8HW2LyGPt//w==
Message-ID: <sashiko-outbox-286056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
References: <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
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
Date: Wed, 23 Dec 2026 12:07:58 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> Commit 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs
> attributes") restored write access to the UVC_ATTR() attributes with
> S_IWUGO instead of S_IWUSR, so every one of them has been mode 0666
> since. configfs directories are 0755, so any local user can rewrite the
> descriptors of a UVC function that root has set up but not yet bound:
> the control header, the processing unit, camera and output terminal
> fields, the streaming header and the format, frame and color matching
> attributes. The host sees the result the next time the gadget is bound.
>=20
> For example, on a stock 7.0 kernel with a uvc.0 function created by
> root:
>=20
>   $ cd .../uvc.0/control/terminal/camera/default
>   $ sudo -u nobody sh -c 'echo 0 > bmControls'; cat bmControls
>   0 0 0
>=20
> Use 0644, which matches CONFIGFS_ATTR() and every other configfs
> attribute in the tree. sysfs rejects other-writable attributes at
> build time with VERIFY_OCTAL_PERMISSIONS().
>=20
> Fixes: 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs attri=
butes")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-usb-uvc-co=
nfigfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk?part=3D1
