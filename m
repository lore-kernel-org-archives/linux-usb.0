Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094744;
	b=oBj/wWhxpNPme3q91WUuH/Wf3QN6RhFFER3a9l81xkdXy8raSV6efZqdGeI/gRcBj26a
	 mSytDIm53aBReTlsfeM7VUTr5++XLJEY5dKoMU5jFcul/Q2iTQktkcozwLD9Jk/jfddRO
	 U1IXIN6KUY8Yc23Hm1dxFUvYDgkOEv1o2Oy7fCTGi7YZbCzg+jKTBgu2qyf/YDpYVSQsi
	 wA+4P3xViHmOINgQ+fucqAP4n4zyKPxuKGb5+hUOs1k/Pvpmko2nYH6cRyuyOGLI9xsOt
	 l9Dd4oVLelYzS6iYIY7OzH/ezVR+96XdIlQvx6siyZowOgJzramlBJlgjdI92z4BfnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YURBD28aI+ARsXQkNufPFEdRdt1bJRDMmYW8/l44s8A=;
	b=MxJwcKVLEuzj7X4chRq1EN/PgYiO2GrowXMDoL2SxGvtiWRwlBz6w3gRQ5tkTQzdSfGh
	 wTQdV8VJfq0rpaPIXATilYOKBaq2QJY243wV0eocKL7SPLvem1Ca3eFUrxVL6R+Hu8W+3
	 onQQKmLuuzgPaIspjbuML1VIYLq7yHuUszqNwhnag4BKSOnz16upj5iijSKy8DU8KPbs+
	 YVHUQuRY/w3RoXiWf2PGw9qGOeS4Vuo0RJhP9NK6ZLvWF3/pbgVOqa7kRsX4GK/z/TZxs
	 64AiLvJh+M8RGOmfS7K+xT24jfXsMCKmi9/P0Q5zYjlX9FBWArtg5PHXYbCrumKT8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiTTstjQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC68606A32D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiTTstjQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35C9F1F01564;
	Sat, 12 Dec 2026 16:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094744;
	bh=YURBD28aI+ARsXQkNufPFEdRdt1bJRDMmYW8/l44s8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiTTstjQj26OqsZqGYmFa/7OEpmX+ExuAF6epoeCpaCm8bEMsoJ1vrWfW/NvF7l6N
	 n3yVtevtcSEs4nE97qpb6V2jZPqBUmWuVInNaw5QkKM16YvH+96Ys/Xm/xvtt/r6xF
	 TGngD7k8Zza5g9iCKAj2vC2cfYTOGGN6UHjtIwxomP6TugOd9d7vvvMjeNbOArQQOp
	 ZzuoXZr4T5LNYH1qFOAaV/ykl7SPgTZPzng7FtodoTYLrWQnv117Sg0DFy2vxYEEtA
	 Yw4UFEXJYKwsxoGX5ppPN4SbqkPfCWwSqGC2zadzwRlqGerI2FOrQ3hBY92CBIrWPN
	 wPbyYzHE2zNmA==
Message-ID: <sashiko-outbox-265813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] net: usb: ipheth: fix carrier_work UAF on
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-iphwq-66-v1-1-d9736d638845@certik.com>
References: <20261212-iphwq-66-v1-1-d9736d638845@certik.com>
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
Date: Sat, 12 Dec 2026 16:59:03 +0000

> From: Doruk Tan Ozturk <doruk@0sec.ai>
>=20
> commit fde39b8a521780391fb4e5bda2c0aa4928947f12 upstream.
>=20
> ipheth_sndbulk_callback() re-arms the carrier-check work on any
> non-zero URB status:
>=20
> 	else
> 		schedule_delayed_work(&dev->carrier_work, 0);
>=20
> Nothing ties that to the interface being up, so the work can be armed
> again after ipheth_close() has already drained it, and stay armed
> until the netdev whose private area embeds it is freed.
>=20
> On unplug with a TX URB in flight, ipheth_disconnect() drains the work
> [ ... ]
> Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
> Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> [ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-iphwq-66-v=
1-1-d9736d638845@certik.com?part=3D1
