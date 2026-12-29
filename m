Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539977;
	b=ADYRCyV4PXcHDIZlgvgWupHkixkzvMty6g2ZWBIHeAcAp4QLHG2duAuOPBML5sRnCKIx
	 /q6Y+8Ur4an/SozS4kJjGmBs+A5eDFyK9EzBMo2NObYwyyhFDo3y75FgAbHb5eUpnyoTR
	 NQKDL/OF6jNXdpukaRWunQM+wpy2XNAXyw2hqKZu9NNFuHEXfzhdLOMtqtZsSOM67LypY
	 0pzXpiP0Ohg6FtcwbrG9IOlLR73EHV4NJJcsDZhVRx0BS7jzgoZUaB6BIAFRBAu+q1iFF
	 WV3VpTo9KWYHfqUB4UmvOcxvEvdCbXaYr/nTIYeUfg/DyN4IYruGDdsNuPXr9Luh/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SAPnIw4RT9tSbI5m63DOV9+9Wn3jK3XdOI6yXNYCL6c=;
	b=3GDAcCAbJD/2guE+JMIxAkokWtGcbsSrOeObFgU42tvZGL+dm/g8GuKmWBf6XNVgD/BX
	 5FcY7/bIaM+6plppiMjRc4OeIB5UwX7hYaw5zf5oa4eaH1gw5GRgRUHyVp81dX9+j8rzS
	 ttHZufSilGTomynTWQj09vP3wCH/T7eWrz76nVZfa0br70LHE49DbPYsU9XqCI2BtyIcI
	 uKJrrkTWDy+ybOjq566MeyaVqdtGKdnPrB+PyY/1CSs4HLHkhJcwgZU/Cqj2HxPqi2n8L
	 Wr2y2/GmYWo9tAVJdTsCkYf97LsSFOeyyBFEXJvpXGLxmeyyVuxmyVbz5ANUNqqUYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmu9O+Js;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48649606A685
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmu9O+Js
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C291F000D9;
	Tue, 29 Dec 2026 10:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798539976;
	bh=SAPnIw4RT9tSbI5m63DOV9+9Wn3jK3XdOI6yXNYCL6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fmu9O+JsAtfme6gqBw7MPGOziA35XezDleJWxmP3SACAk2YMO/N8IhyXvp0UX9Vyo
	 U30jZ3zcuBVe4rfRwaDvXlsgg2Mx6s0ojPTtsvnzUVxpOJ9GoSw+Jy3+xjo+vz0DrR
	 /muSQ27a7laQKFHUkgUV1mi0nDXvze3PgklvTgZxcHr+sRoAfTMtlNeAtYLM7MwFsp
	 EmWyMagx0Hm41dsxh7KKwQSQpYIN6BXldCeok/hNR97gVDlxgB6aHTMHiUAYxntgwG
	 +ADewoPsaX/QvmdArWeO9mqrAZb5sSaIQ5Gi1Wx/XEyF6KeWv3JCXWv24uUj0gx+YO
	 9kdJ8jso5UX4g==
Message-ID: <sashiko-outbox-291349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: typec: Add wakeup support for pmic-typec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rakesh Kota" <rakesh.kota@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 10:26:16 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: qcom-pmic-typec: support waking system f..."): 5
  potential issues (4 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-add_wakeup=
_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com
