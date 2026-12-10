Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914721;
	b=Ui9ltATKQhGy1LFwGmU/vU5Z7mWYYR3Px1GM8ZhGVtFHLANxBhNmRSO9K45VBHtvl8BY
	 GX4Q0kkpWYb8TItQNftDIFrkHxMtlk2nOmCWudrODgsYJdedAYkcbqKIwbQfYwZKfIVQO
	 fmrO7MJUOl+toBkBCUF3WheVEfcMQeDb8thgQvaZNcmcXtiCjQGvtzEiNfIqAKGZQIxs0
	 2o/7MnMJd5/8WZvGO15r/jtDs2P6lduEhxxPhmFz1754EC1u8Wn3i5dtqnFLLggeUKnS9
	 CqscIIwSmYTo8iojTRDliEzd6fYSjpPjuU/VQV8p9kT9uyM+Yq8biKst8vFb2O31Olg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6FkPoP1xox73QzJ/M4sMxsdXK0K0Xdgm0PvRATZzICI=;
	b=rslVtJnR13Ng+xRZ0wUTbsaFPCysgCa/wciO4QbIQteRycygJdjgX0WeiiJn4IBCoG9q
	 bsBTjT8SPnKjeL/KAx1punZ8eUFZIR3vOZDACvWhbMHx4DxSMjQzDW/7nQx9bqbO31c9P
	 hJpjSsU2F1vsDZFonVRvCC8tCGEe2mjiMWcO2H65NFgCWIdCxFtvodq43QPfrkXXjmjkd
	 DnOlPRYBKaCJlLORVYmDbgf4i6rdB1q+3JALpCCt0TAt1J0fq8ihc5fz95kAemsAA1uFu
	 ZDGD2NZGcPaJHw1UCBZ2qCB7V/yHJa8hKByTjMSX8nWdCT1OsUsT7fEgOu39Tpx5+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5lqXB9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F5D60A3820
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5lqXB9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936B61F0181E;
	Thu, 10 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914721;
	bh=6FkPoP1xox73QzJ/M4sMxsdXK0K0Xdgm0PvRATZzICI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5lqXB9zPZUQkUvbLpBUUe4qf4EHD7b7gocp3MpJ1hNlvT1/eqjELlu2n3cOmDw3N
	 aRMbrt4FduDqOBqKcSg6Jj7QipGFcDIcOvulZi/ZtbA0C/xxzemNxK8plMsZCwwugd
	 ZJ+ObEU8TEfux7rkmalOOewWSR3ERSxEhfXVb5zCIsUAFNlYmWRf0L0PlHH5tA1lLb
	 621UYHpC78+3AVdMbU2+NLWvZ2zjhy2Vq8tzXY9RIfl6g/h4W2DVtikoIgk//XC6gV
	 NqrNpKD9zXQttsHNFH1TZLguZHb/I3Jw+DAZ9M3fKYAhkkThBrtHMsvJ6OdB8+NFzp
	 tyNidSiUh2Qvw==
Message-ID: <sashiko-outbox-261375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] arm64: zynqmp: dts: Update USB hub description
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Simek" <michal.simek@amd.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlVTQiBTVUJTWVNURU0=?= <linux-usb@vger.kernel.org>
In-Reply-To: <cover.1796913299.git.michal.simek@amd.com>
References: <cover.1796913299.git.michal.simek@amd.com>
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
Date: Thu, 10 Dec 2026 14:58:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("dt-bindings: usb: microchip,usb5744: Allow post-init..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("arm64: zynqmp: dts: Wire gpio-delay driver for USB h..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796913299.gi=
t.michal.simek@amd.com
