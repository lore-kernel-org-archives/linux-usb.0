Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878046;
	b=KGzP3RGqLIJJfFOPRz5zZ9a8uhwXvTxs/CbKbryEiOwhJIHl0+cbDGlk8s47LgaS8yEo
	 dhST8lZ1DbnIl12oYsA+NHTQ69xO7ml17aa4ID7kq5mLGbxP0v2npgLAIRM3fIEN052+5
	 j6d/14ycJ+sQB4LPOReuMIizv+cT4sMkxv74T6BBEvp0lVV2djSse7b0rE+Qv7Px24rl5
	 MODM0ruVNIs/JuiSVA3Rbe6pr2Ygdih+dX6/ATNxCvci5dN8VKe4YozxM4FeeOHIGMl3k
	 VM59Wj6gCMLDsDVFfbPy0fBsj/yj+a4Z2hfzwHPlxn8Up0XOHlc6+wn8T/WWQwj4nkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0HAyv/axTK+T5w2GrZTmCTrnOL/j4e2A2GP2yq+6YQ=;
	b=eDWyJwvqeesec3fGsl0mpIK+WyuBOfEO48Nn+dHT+xvZY0dlgUfViyeeeiJmUUAXkOsU
	 aJILvAMBPgL7GUvv7EtkxHQkPsl1OrdpcA+Y4BikfSi8z/U/NzMaIwyfotzwZT5lyGo9p
	 TjuKdna7xcVSwmVsjYaYrg+9xvxm8xA3pdWkzn2hXMXRhpb8mmBjXCFmR/KXP2N1Ea+5A
	 PJejmMwdktzY7vFKti8LTrApHpD61gwUO95gGM6RIQK8CAejo49te/bjhtuLJ8dCqrtgn
	 iGKlL1PTV3obyURr9BjRcRcyOPmFoswk6o/lymNzFEH+vlw4Pe0lAmEet8E6FG+Jqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOjnLoQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33260606A6A1
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOjnLoQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E1A1F000DD;
	Mon, 21 Dec 2026 18:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878045;
	bh=A0HAyv/axTK+T5w2GrZTmCTrnOL/j4e2A2GP2yq+6YQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOjnLoQL0mqwqifSwNrsVuPaFoasRaPk74hk2IrblGO4WvJCmbe+Xcd6v+kaoxuGk
	 +4B85cNuz7GsA36hstZIjYM0OJbENAFLie5u96CxUEJXJx9uW7PAwXv1khNRQEvJww
	 /Y0Voj5lutu2SFR/pyMVt1/wHfKkDL4k9UD7WqkuDCW94YQGGCgqL1e82AtPsEtHNs
	 kZuWEROPECcikF1QQuel+SHjf6C6mVqX26wueqZ8xZj3qmiSUO2GJfcgExRqqKxCaj
	 4Hvy+TOg5uEbGx8IgvPYBIN56vlOuQhStqWRtwyqFQPVtNxiID23gsFmpf+Z9J/HsE
	 z96QbZlxcaXew==
Message-ID: <sashiko-outbox-282468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] usb: typec: tipd: Disable mode control for
 CD321x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-497-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-497-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:34:05 +0000

> From: Sven Peter <sven@kernel.org>
>=20
> [ Upstream commit 052024d03b263b7e649021f3e02098928aea249c ]
>=20
> Apple's CD321X firmware controls which alternate mode is entered and
> cannot be influenced from Linux. Set the no_mode_control capability to
> accurately reflect this to the typec subsystem.
>=20
> Signed-off-by: Sven Peter <sven@kernel.org>
> Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Link: https://patch.msgid.link/20260906-b4-tipd-mode-ctrl-v1-1-71032eaaa4=
52@kernel.org
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-497-sashal@kernel.org?part=3D1
