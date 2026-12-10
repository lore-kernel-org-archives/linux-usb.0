Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902188;
	b=MIQTyCKNFbyHxlWW5jQ6XGXSfJJfpL0ofP0LpFXWRDd2h7roqsW3DPIUEyP5Zqcm2/5Q
	 w9tDcSQ3gY/mAIqtYihrvhlMqNHZQokHgI+AigyLrLLmJxsS+Jm9Bg9jYlRxoSxxlDEFt
	 K1xnimdXdiegoKONm3/DoqmLRjyfI6WeOwpZtcxbfInyrfFAJM8xPz2pk6hMg/2PEX5g6
	 gAp4wn54r1he2NhYeBwFewFDZAgRqd//5TNORmTBNiI8WmIBaMVaqPm/gJNiPuN1upB8F
	 Rzg55ySPCHCJOc6GVq7kp9eQIl3MA1wE85LpKiknL6gB0XpGc2WEtQUMB1IqREO+tXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IBhESr/0GFs/HDdh5sUJkj7XyP1Q5xQn/UPZmh132u0=;
	b=CBeeZaYgrVKsFnX1sYxsYBE4eeVtJztnc3Tpi+FBHVOpWGUwBvjawOPbAoIz0fCbwN72
	 OIWcC5sUa8U6n7frv+JjNi6gBWJuCan2VrJixb5giR4I+NiCqKVX4ByrnmbHgM28QXL+A
	 eGhOoPhnZR+faNFcnk7wAV7CJB/FGXAcLmGXJirpXgogdm9CMozI872xg7FKC7GEF1tJD
	 TdFRnef3jEgO4ejllUDljIglS2o2qHx7y8LjAukRsEK6Iz3Bf9gqoi21eN4BqYB716hUu
	 a0VK37cVbdzojNklEhjwLpjNl7iEu8PCY8GlLLLiOBNK9PhBssC7LzTIN/qKZkxtnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mB3YXj9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD14606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 11:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mB3YXj9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861A01F0092B;
	Thu, 10 Dec 2026 11:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902188;
	bh=IBhESr/0GFs/HDdh5sUJkj7XyP1Q5xQn/UPZmh132u0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mB3YXj9G7i4KtV2ETSlm+E5C5LBdTqxYKn6Jb8E22q7mZrMuJxFSl0ICtswFZ0lzy
	 DlN557ZNdG4/kVIplUCwj3Z6p5JHhdw9GXcCxofaGvDpAJkQBMBOp9cmb3EWeqleHY
	 0zSmWxd/dHytefFviMHdYZhW6XO5byCqOkpO9YUZB+DIjFtJt+sy2bmlFdQncWclUX
	 2mpXT8Ja95Nsg68qz6QDOg/smuKOx3K5XG6h3+fNmRzMslCMKArXanZ4+rCiwtOAUB
	 0JH4vjvpek3mRya1huZ7Ge8pw9o/AQi2lOe/7IUiAw/ePtUTo8iL1loU+8L+1t+lyX
	 DaezTVT9HLTQA==
Message-ID: <sashiko-outbox-260908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Max Andreev" <drunkbatya.js@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210111741.79633-1-drunkbatya.js@gmail.com>
References: <20261210111741.79633-1-drunkbatya.js@gmail.com>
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
Date: Thu, 10 Dec 2026 11:29:48 +0000

> On FRS TCPC stops sinking and starts sourcing VBUS by itself.
> TCPM finds out about it through the TCPM_SOURCING_VBUS event
> and sets vbus_source, but nobody sets vbus_charge back to false
> and calls power_supply_changed().
>=20
> This is another part of the same problem as commit 863c74a0a63c
> ("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
> On FRS TCPC switches the power role on its own, and TCPM needs to
> update its state to match. That commit lets the TCPC driver know about it,
> while this one fixes TCPM's own sink flag.
>=20
> The port's power supply still reports being online with the old
> voltage and current, even though the port is now sourcing power.
> On Pixel 11 Pro XL the charging session is not closed and the
> battery defender state is not reset, this makes charging throttle
> after the next attach.
>=20
> Clear vbus_charge together with setting vbus_source.
>=20
> Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role SW=
AP(FRS)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210111741.7963=
3-1-drunkbatya.js@gmail.com?part=3D1
