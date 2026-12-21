Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=iMIC5a/bbSmbww3/FRMz254dPhHDjcyXWSijhiCmXyZsTNwFHsGahdAlK14WdbEf/BZ6
	 BMfSWJ1T3w59PXJIL+dSUal/U7R1kr/0P+chhTIk20IAM8DwJd994ermY7xFehF1E/uIp
	 Mv6x4cAZkJUL7exwczcEjtDZaxxU8yOh5RXRJ77XOjIi9tUvwyBHs/xLy/loosM6DUdk9
	 TENxXlQ/AjOH9kEUYryJibEQF2qtXnBkhaJ20WqHM31qC9SKd/X87o0KEggKa+1oGbaHf
	 PJmqYiy3xLvlTs4EI/x7pmksXvta4rAiHUDa7d5GxXHyif1ic5KNl7sBz1cGAh5sAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TmXyZMuPSRY3LzQsO5f3takIQWWnJwKUguf5ELegLn8=;
	b=PmSWKM7gu8RMSHsZdWlNEHru03UHyQZhXfZfYFVoIUMeJhDr16Wt3WY4z7aRby3qpcRP
	 C0bkvXmRiEYiwGqS3ggyh4OFOqeaFmgCL74nvmoJOIMCFuniJCKUZnuO8U5NEd3zza5hz
	 /+2agYNW7oFqnwg4dcxcPNr0H7Ag5o9gqXExOXKdkiywtWnZVCBKfcc/IAItyFKRXcNk8
	 ZiHBd22lCAhmlOdFEWcidVPx1r6g9DLKxkgGwTMDyx71YclrFa5LwUpSN05uMqyIFGHFY
	 +VlcW0BRMWdVQlSpe/GkBwpEblOq9HkmEbaUuHVuSUKpa0rfQsBjpDfL97Aox1HjHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAbpXOcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C0606A337
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 20:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAbpXOcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E899B1F000DD;
	Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883317;
	bh=TmXyZMuPSRY3LzQsO5f3takIQWWnJwKUguf5ELegLn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAbpXOcUA8gATBDpTo/YIViyy/HOgEuAxamGEToDJbGhTAWWG02x8b6ye3yIYoIN4
	 +8UQLMNYO5I2JLS7n9+BMne/naSnDbyLvBMtmxOVAAjyDZ/Ngb0lRSbNHQxAyOwhL9
	 f9JU/3AlyFLcMt5Mc/ntxky5UeeX9mlH1HvhvKhH2qeVEG1C5kybaJ86NhLFgGMgOI
	 gl5T0sriJLZfT3682+2onyjKDaTY4058uuMtWiu+7GIzDDHyQtBUTB3S3wbThgUtWI
	 7CmN9whxi6SltbivQdjXUKNMiryWEM8nuB5lfmzsmQgc0mCnJx2xlnaY5//nbXW0Ob
	 DmgDZtAXbmA/A==
Message-ID: <sashiko-outbox-283124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] usb: chipidea: ci_hdrc_imx: Propagate
 errors from optional IRQ lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1167-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1167-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:01:56 +0000

> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> [ Upstream commit d32f8ff69d5fc33aa1979cfd85c3bede4305fecd ]
>=20
> platform_get_irq_optional() returns a positive IRQ number on success or
> a negative error code on failure. For an optional IRQ, -ENXIO indicates
> that no IRQ is available, while other errors should be propagated.
>=20
> Propagate errors such as -EPROBE_DEFER and -EINVAL instead of continuing
> probe without the IRQ.
>=20
> Acked-by: Peter Chen <peter.chen@kernel.org>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Link: https://patch.msgid.link/20260810093112.47807-1-phucduc.bui@gmail.c=
om
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1167-sashal@kernel.org?part=3D1
