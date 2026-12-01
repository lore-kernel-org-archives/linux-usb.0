Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159424;
	b=thBJiTY42RwXWa8EExRhNDxIfIXRHFH5imBJiaD/Zff4er8ZGFTqZUwfdsLaZlY5TTLm
	 hMwhIeKVSHSftqR7tIDqfy9Fw5w1tkkP9+e6sZlppZkgBOJjkU5L9sDySfJaEtTVdO7mM
	 /Vojdc3idJjCuGgP6ago9jDJhi1Unui4VMzpos5EFOKI6Z6aUE9j3N1nsNhOsWD/1Bqyb
	 lQDWtIDOCXNiiQglj75MZvE4NRv7t6RJ3YZSaHjzLUsfXKZahC8OJJsd4zK4cUvW7nsVn
	 ZrXQLKG/z2h75WFFFPfXbAMhWerjXOgSMVdLM4qBJk2o6dqDPGQYvuUDkTJ/E6A64xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KMD7aLO98y3KXSvRg3en3uvIJQNr3adL1H3H2duN0u8=;
	b=VORIvJq/saJ59cZtqVyxIkLSBX7oDLJtRuVxbrikhgQK41XlT0CABGQscDr6XqqdECgL
	 xRR79hiyNOTXfqoboa+ueG2bFyrt0amYV2budne0sLaux1hyGVOZpAF32jpA/4TUffNlW
	 /Cami8p3guDTbpkF1p+OWGjVhpESqI6Wew15SwU4J5aNvg7aqjFDTYLPZF4VmCxvER30Q
	 dzG3PW2sCCKl+hDtDmfcKeX53u+y+q8fiiuBT//GhDM/yNVy5/sx43U/vVZ2v+VLjfi4S
	 s6ObYhibOh4PsM+Xmtg81S7wZmfBdNdxsny+FltnKOVlHkDDrR5aNC3pT4h7fAoqMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8cdmCHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E355F606A327
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 21:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8cdmCHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74CF91F00897;
	Tue,  1 Dec 2026 21:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159423;
	bh=KMD7aLO98y3KXSvRg3en3uvIJQNr3adL1H3H2duN0u8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8cdmCHlS/pn33ejDNdSryr7taeR0DWSsmH5rbMjY9flsaKp6QizjOvbyHW0qyx1d
	 pvN71qcZpBcbELRDOeJ4U3JUi882VT6ZEvgeCG9NOn+K1LAfrKGaYSCIPsaUgl/f9P
	 fS4Omf6YVeZpOp7OEbN2gqyVgiFY2T7q5fvUQ89U7YVHCxne3icJz4sRTDQK78V/Gp
	 DXn0QAUImyS2Od3HJIXrroGhYSYawDh4a/acusFNnZFyPA5b/V/LCku4D7ws5qWeHL
	 l3itx2tRNI616frVx5AlIewVH3ZApTZxDbJtL6ro033O4g7RsZVzX2ZU3F1xgQl6Gx
	 BtdOUAiHjay8g==
Message-ID: <sashiko-outbox-244271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Ignore PD capabilities not starting
 with vSafe5V
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201210400.229743-2-pmenzel@molgen.mpg.de>
References: <20261201210400.229743-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 21:10:23 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> On the Dell XPS 13 9310 (system firmware/BIOS 3.17.0, 3.37.0) and the Dell
> XPS 9315 (BIOS 1.26.0), the PPM answers GET_PDOS for the connectors=E2=80=
=99 own
> Source Capabilities on both ports with a single, invalid PDO 0x912c2aa8,
> independent of whether a partner is attached. It decodes as a Variable
> Supply with a minimum voltage above its maximum, which is exported
> unchanged:
>=20
>     $ grep -r . /sys/class/usb_power_delivery/pd0/source-capabilities/1:v=
ariable_supply/
>     =E2=80=A6/maximum_current:6800mA
>     =E2=80=A6/maximum_voltage:13700mV
>     =E2=80=A6/minimum_voltage:38900mV
>=20
> The ports actually offer 5 V at 3 A. A Samsung Galaxy Tab A requested
> 3 A from PDO 1 (RDO 0x1304b12c in GET_CONNECTOR_STATUS), and the PDO=E2=
=80=99s
> upper half 0x912c equals the lower half of a 5 V/3 A Fixed Supply PDO.
> [ ... ]
> The port=E2=80=99s sink capabilities and the partner capabilities of the
> attached 45 W Dell adapter are registered as before.
>=20
> Fixes: b04e1747fbcc ("usb: typec: ucsi: Register USB Power Delivery Capab=
ilities")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201210400.2297=
43-2-pmenzel@molgen.mpg.de?part=3D1
