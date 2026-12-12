Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066666;
	b=Dc3Q1wJz1+OCTKodP+LMwyU/KRytnROnt94PHi8OjQ/B+L1aGknRoLqOJRBdlUqYwdOw
	 hQlwp7t8qJCvAFSzRowxxpZM5ADmM5GsE0eLcBtOZ1d1Hootu444U/U7xSROhj24TdEoF
	 wRSengjpOj/4IXt7msy/jOb0iTDsA9db9xYERN5npDWxHXzb64nlFkaEqHZJEWGcDs2iU
	 BxaSQQ7vyDK581B5Ovj3Wu/uNjIAO4WtNgyjNH7gXc7HcaKYKAak/2dyzkWTxZ4rEIBsl
	 Vf1X5BllmfxtkzyDdx9dGjT2KwjleXXH0yh6dcScv9T+oOYZJA6lXw9AlUraPvDmTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sY0sovKDJVCg8mQtKALvOx0FIKtoyfbPybwCaDuZykQ=;
	b=XfS3EJKpCV0Qi57xJOjJykpM8u/7FI6Bme0evmv4iYy6H3tSL0AJ3BNKWA1dvZkVJi1O
	 KfZ3uBFG9XFL+f8ZF/Eu1fxH1hlbPKdYo8EL+1WIXrEdSto2FYpCAsNtppR67XrFmJE+b
	 B//KcrqB54Wu5IBtZpVHPLZda8uhp+aON7eoEAVbJWhePqNvh961Ekp3sWA4uQqKa/TC0
	 B1YCWHOKq8rpnF0UO9RlHgq/y5sCII4nQSdvLebhAesw9jzTorHwz2msNso4B96V3UcYZ
	 MLKJM9+y7WiCU9ZH5Y/fgls3RLVp/+6KbOc2LdE25m6wSUTdhxslOzSRtu2FL0tfPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsoYjXIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501EA606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsoYjXIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01CB61F00936;
	Sat, 12 Dec 2026 09:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066666;
	bh=sY0sovKDJVCg8mQtKALvOx0FIKtoyfbPybwCaDuZykQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YsoYjXIAwYGOvvKZGQGxDK9KOK/PrgFNAClIB6Dr9VxRjnnglyddnXsR2f5yTC+IO
	 1U5rl+W8bpwnWcSaspgbVXsNWu4VHuEpSOOGMHo2CfdDQJvup2JrNyavi0zKrGkQez
	 OgI0SxrQ9cHaiX17SBngkcVOz8aDEy5ZYav8S1lIXiuIACcrqdE3/Ln8KfwX0Dh6k3
	 Z2RUCsiUU7btjzA+iHklsyB5b9V/K957gBqNBPbaMTp0ARZ2TM9PHwl2R9tSToN+J5
	 IF/bR2y9pwEVLNeeOeosS0GVbyOaI8auiueBvzkZ9z4GEEztNC5JiS7QzDacM00xSb
	 sAqj4RhfyO7mQ==
Message-ID: <sashiko-outbox-265263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: tipd: fix stale connect error in polling
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_BCCF12243D58B7CE892813F63CCF7D5CDA06@qq.com>
References: <sashiko-outbox-264945@kernel.org>
 <tencent_BCCF12243D58B7CE892813F63CCF7D5CDA06@qq.com>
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
Date: Sat, 12 Dec 2026 09:11:05 +0000

> If the connect callback fails, tps6598x_probe() logs the error but
> continues with interrupt setup. In polling mode, it queues tps->wq_poll
> and then jumps to err_disconnect because ret still holds the connect
> error. This leaves the work queued, so tps6598x_poll_work() can run
> after devres has freed the driver data.
>=20
> Move the ret check into the client->irq branch immediately after
> devm_request_threaded_irq(), so only IRQ registration failure takes the
> error path. Polling mode no longer inherits the connect error and probe
> can complete successfully.
>=20
> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling inter=
rupts status")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_BCCF12243D5=
8B7CE892813F63CCF7D5CDA06@qq.com?part=3D1
