Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360823;
	b=Rlu7cgS9iaRfm95VeFDbMpUYV7MoYWVpdqBI7oJ/5c6XszoTJXJaia/Ou/mIMlGK/E+o
	 rAbfKIdTwpgA3HRXUWdQkEe26SNLAcp+AXa4hl12r0PRaEjwK/DOPQqq07m+9JdW/DPMS
	 C8jsdz1SoDXwweUQwHxMpf+c+yfPKmDspTVY7isuiPHaIPxIgpFCYn7H9/+MHDsJoU0aj
	 J/ZpVxKi36fgGerJY5/ZIT5sU64R4b0JX7FLQr5XEdadipU11ShaxVWvA0DRq7WuquuGa
	 ujSBmyiRof+05BRwnSlreBF6hd1y9fFTrd1G2YngR8ilXm8C9sCjXofkFd4V+BUwCog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jn7Rh3Zh2/DHfGAKd607FYU86xeXBP0NG1jZtlD7dkM=;
	b=QbRTEfEDx4kim0srs0zunzqjuAc8RZYSm/W2sPhLuWb9eHOx76rdtDyhyTckrCQAt+Xk
	 OfVkfBVpkyz78wJq8XF4XOJIEO4PM2uoljOP4/+NT3ZWP4OoG/wsBEd3jKPhcbrBUZhaZ
	 voCcPyl2Kl9NSzYZDvfQ8y9bAVvOdXZDtCRC0h/dVfcNNXS7IkTiibghdXg4WlGomoHdG
	 nx7gxAACZnkEjKJsKLRfqPgmiB0P89IiKl3ceH+XP/Mvt89LKjlA6rFJVNwcACnKLOjoe
	 mycOSVoK0qsm7QLzF7peNPC2Ec2hi43eKeHyWmVtkHo7Sy6tBjIZPr0XcYJ5ZGta/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHsdhNQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E902606A329
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHsdhNQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8A11F01564;
	Tue, 15 Dec 2026 18:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360822;
	bh=jn7Rh3Zh2/DHfGAKd607FYU86xeXBP0NG1jZtlD7dkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHsdhNQ5oE0+F7fx7Z0aqjVBITMiNmd/Efi6r/pU2gd+TsN7KkT53V3XMtjUUNCsy
	 v35P9JPYhYWKz/FL3uB4IQZSpGTFM5l0GdPvmFtEM/zDQnIwA2mJVwSRQ7/AzhqlLs
	 0k7kqy+gWReX2OxEuCEvgbNHCqG5mggQkqm6cntUTUGl0E1bo5YQ6C3XFFZ/OiwB5r
	 JG3/N4iURT8qdli5W/UfLx143QdMlYPLfmHcI2kHYQsuxOXdqzaNwop9X6cX1REERi
	 WQugr1Qpilj5jHZs1V5TLEwslqlpqNTldUZSzGcqQoNA5Me2iU9FkWRelxft1z/I+/
	 Tve6qxSDjSP4Q==
Message-ID: <sashiko-outbox-271281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:53:42 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("dt-bindings: usb: ci-hdrc-usb2: allow required-opps..."): 1
  potential issue (1 Low)
- Patch 3 ("usb: chipidea: msm: keep the glue device from runtim..."): 1
  potential issue (1 Low)
- Patch 4 ("usb: chipidea: host: calibrate the PHY after startin..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-hs=
ic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
