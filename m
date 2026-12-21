Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821403;
	b=3UDZTNycTmyzlhhGgYiZK1njJHOe6RSkPF6EOSeMz1H2BhWaZn+DeTuzRwdJsDl6P1oZ
	 tmHwE+JMWib1BO7RZotP6am+y6dposWMhqQHYeohXdJ0urNI77+kia7G2mZiVDNKp9CGz
	 1SYyQfayayuzB6kJyoh5nznTse+5zACpmnbvK8wmQv0vCf1fLr7TwdhtZ9mrt+rlVdiYI
	 pasQwzlCoKrNbKQSqJHXtOIOVygZbvXc0TlMuwf8QbykOIocNr3RGdBDyowHRta4V67hJ
	 GxQnOjdFIamP04gE8ZSbaUunPQJn+8o7rmSsOnn4s9PYCEA7vhIB4qsvf/Ve7nrot7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7cp9C2dJGgqq1ajNPGIUVMi8YBmzKrDU6p22jXoBJ3k=;
	b=ex0vMQg35fFcNNanKf0IVAHzIie3b38rV4LgkvYenVYCZ6ZaNRwll56Kux/Pv3wT7kd7
	 2XQ5daY06gx6tc063W+Gpn5q/xPQddEOcD6o63/B2IpvwiOS4yJlG2WwFsDmEQRy3/bZy
	 aqfAWsNrj+MpuX4EAIgM1ZDevyeDn2g3F4ON9G0JwQ2Zaoz7CieHx/h3n+8k/hZcSYhga
	 9kj37fcVdZXIbyGxMEi40SMNLD8O9AaueikoHyZ7FD723PttxQlXg6xzs3jWnErFM/OT3
	 72PdhrM6GfrKAcFdPfs+lTAzWr6/KePpYL4fOKBtXIRopKGskF1FPOx2CyY4SM9aHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMHOuhu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A082606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 02:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMHOuhu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66901F000D9;
	Mon, 21 Dec 2026 02:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821403;
	bh=7cp9C2dJGgqq1ajNPGIUVMi8YBmzKrDU6p22jXoBJ3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BMHOuhu9W9/qAjD10PxPev2GA8sMgDkNdBTr3uiXEDnn4g00Du4f75PYLjxoPSOlj
	 pAmg5R7aR1/EtcJ+vw9a1dAxY86y97V9PvJvAqw4OlrHGs6IczM7hDoVPgccaU701F
	 HVK8kiDyTBvD84kbNqQukBdSxoBHF5UG0dscomxizJsOvF/12DFF5D5C0v6PKBoeEx
	 02tPFAGCOmQ2Ic7s0sa64Q527brPV9PZe54jIEViRjOyGwo+GHK4ruxip23t/etgAA
	 Naiw+1BO2Q5bFwzyU5i/SvwJIh6KdcvMQw9Tqk8zGr/2npAwkcHabOrWC942T0oL+7
	 4G4ECcDiRGWrQ==
Message-ID: <sashiko-outbox-280878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] Revert "r8152: Use BMSR to detect the link state"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linmao Li" <lilinmao@kylinos.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221024059.3427569-1-lilinmao@kylinos.cn>
References: <20261221024059.3427569-1-lilinmao@kylinos.cn>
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
Date: Mon, 21 Dec 2026 02:50:02 +0000

> This reverts commit 85b4bc79dde77aadda0929a22f3532b208a3e1f8.
>=20
> With that commit, the carrier of an RTL8156B never comes up: the link
> partner sees the link, but the interface stays NO-CARRIER. The commit
> turns the carrier on only when BMSR_LSTATUS is set, and PLA_PHYSTATUS
> only triggers a recheck, so the carrier stays off if BMSR keeps
> reporting link down. The reporter confirmed that reverting the commit
> on top of 6.18.68 restores the link.
>=20
> This brings back the unknown speed that the first query after link up
> can report, which is less severe than losing the link.
>=20
> Fixes: 85b4bc79dde7 ("r8152: Use BMSR to detect the link state")
> Cc: stable@vger.kernel.org
> Reported-by: Vladimir Timofeenko <vladimir@vtimofeenko.com>
> Closes: https://lore.kernel.org/netdev/7069e172-9bbb-4043-9474-fabb276811=
01@vtimofeenko.com/
> Signed-off-by: Linmao Li <lilinmao@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221024059.3427=
569-1-lilinmao@kylinos.cn?part=3D1
