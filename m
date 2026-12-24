Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123077;
	b=iMXtE4aFt8P/dJ3KFQ7in16UqHn3zuw3uK2/TZm3du/Ybw5H3RHwNLJ3gLOBS+sSbed1
	 flFiNv5x/5C+9eVwGiWAplWrq56gfohjlGD1JrZxQBjC1yTdp683eH8il08zSt6jIwOZC
	 cXZBSH5GtlJ2NNnTWf6T1Go7Vd06Xa1uMjeZoiyc7T0XGMwUzvSAdXxSJQ0ADkZajUBr3
	 G8zfYtHQ5wZYIN4HM8X3tmGKsBVnlBRIGpoUsplK8CGQauwsA/n6s/0T8OEdhfKsb//Fw
	 2myfMXzal6SWrlyc6az/Fmsjke7NqCvPU6bdqU61uj4Zeu1P8j2+hQJcBer5hF+wJJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sB9SjIjit91wi47w5+Rvte+/IGgKh3iz42rdYy9szAc=;
	b=MXIOvaogvOaN5pDzdq6MKGh7WDiWdL06oL9lJREO4aHpFPFRopeXMPLLcIu7x/knJFB+
	 uxeZk00Pd/F6VNbGmEXca6bVQ8rt4ddZ9Q98q37AIH+wHZoH+jBy2N6xEJtI+qDyTBiEv
	 1tAfTJRt+VHLQ/T3CrjM9ZNif2DhVvjN1VB2e30bHwjJonrJV5H+3BGZIUZIZR0JBrlt9
	 EOSCpvBK7kBIaJgkgQqcnHvyNdy7vuelicDKWABt/+21LoPNOJl+j/aTPw/9RRdTZeTWX
	 rY6uCfkzW8F7VxmbCm1LK4BBzXoxtHKMW1CzprqSqONEqlufJeHoIXVfHigQ0dukL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZERJDCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2B9606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZERJDCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24EF91F000D9;
	Thu, 24 Dec 2026 14:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123077;
	bh=sB9SjIjit91wi47w5+Rvte+/IGgKh3iz42rdYy9szAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZERJDCsnq31gGsVa3nmmJaPUyOhEHVedgNRbfqMNoa5fD92HSDSRxt7/Eaf3pdZi
	 QPSYXnmP3+hp2oRhvEh9OWezX8vmcPosK+OIBEIXOuW+oNIQS+XIfjhfZX2g4THItX
	 FGfnzRsFwH0FiTAI0iVtCJ9snU8Q7nQPRI+Q4ktOQh93qpRa7TZ95tc8wwfuMPcaUu
	 ysquWONNpCkTaBtWQd4gFTkONDj0UTAfRKr5Y4F3aJHJIwckuzRjszZD3E2KuB3MWD
	 oQiEgkVknHOayjzLvUUTk2gHPRw1nyGBKK6MZxoQ9A0jhMx0cCwZuE1EZ+ugPk/G1Y
	 Wdp0jM+nVQaFg==
Message-ID: <sashiko-outbox-287434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: tcpm: fix the SVID used to resume
 Discover Modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
References: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
 <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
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
Date: Thu, 24 Dec 2026 14:37:56 +0000

> tcpm_vdm_discovery_work() repeats the step of the Alt Mode discovery
> which was interrupted when the port enters a ready state again. Two of
> its steps build the Discover Modes Message with the SVID list of one
> entity and the index into the list of the other:
>=20
> - In VDM_DISCOVERY_PARTNER_MODES the Message goes to the port partner
>   over SOP, but the SVID is taken from modep_prime->svids[] (the list
>   reported by the cable plug) with the partner's svid_index.
> - In VDM_DISCOVERY_CABLE_MODES the Message goes to the cable plug over
>   SOP', but the index into the plug's list is the partner's svid_index.
>=20
> The SVIDs of the cable plug are only discovered once all modes of the
> partner have been enumerated, so the plug's list is still empty when
> the first case runs: the partner is asked for the modes of SVID 0x0000,
> which it did not report. The partner answers with NAK, and the NAK
> [ ... ]
> Found by code inspection.
>=20
> Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Dis=
cover Identity VDMs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_77B3291DAE3=
F6DA12F73315C53EC01514E0A@qq.com?part=3D1
