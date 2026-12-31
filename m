Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729702;
	b=gGV5a3TCu34Rw0NQW9Pu/oDxwZASSqP1tCqSlzXNF+9OFn6qRqg11EiRKS3gyxpPCxhd
	 TmAGkGTO4oTlJqpEKbPHRKKh5x2sUrs88M44T5CCaRQGOUOWGzOGVd5u3i1bkIyn/AkEc
	 U4nca+WRfCZNzKYOlnf3Ru9PC87YxWzv/0y4G9k1ZRTjBBxCQBkdbSfRb2qtSoO8up2j1
	 4V2wIWHUnhUJT7Rqy3y3lkSZrp+8x7bzI+G40D8DF16gnd/8rrfquzlfwcCxtEGDNXlPq
	 +GpQ2Znte2MaSG21lB1LClTa/xd1VzlW2cEd8ITtj2KQyooljWD65g8Hqz/XT1XzP/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jNGONnFhUxiudDfBBIuxv8DhRotzW/PMT6/WHoJ1jkQ=;
	b=UWvQAbp8+QDNgV5Nz/Tz+m4jZIn59RPIG8Z+tjISYMs7W1P6a7Vhpbk2VGSt2/DHGxKU
	 60iD3QYldLkHeis9qARpM9zJDoJITS+5im1UgiWM8mXZdQgl9PTpc53wKgk3GTHQuIIN5
	 52aUfjaX27Khfhlo5dvf0FBRCjqMC+uh2w9EaImd9tBOa2bprr4yWIeraxFYqW/vbL95S
	 nr3s9w0Dt0uNxmQ9PI3GUhQc1+rfgbyWixzKdSZ9E3JuJYpz6IpsX2z1uPg2yKZUoDIUC
	 6DKdHDwvu9nWGFmIczkyokb5poAeYYwq1uyuu2FQoOGstzUp8FBxfjnf9q+m9Y/mKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqiTRIF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185C3606A68C
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqiTRIF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA3D1F000CA;
	Thu, 31 Dec 2026 15:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729701;
	bh=jNGONnFhUxiudDfBBIuxv8DhRotzW/PMT6/WHoJ1jkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CqiTRIF1e/0GRcs8F3A5cqGrC2FRrr249K+DqUoq/IG8DK936f4wrkKDJEj48HDjt
	 y2F6eXGQJx2jwFfKqbAFbYEZcExZTtV4YLlwfdj6/riK3Mh2IgAbgPGRr9skcvtkiv
	 BM73VJYUbj4+aJH+DEyUy3IuMxcSlscgktAw9mGepzXV/wtzHdzL2qgzCgQkDnrHk5
	 huGG353DJzkzJm/IVkyIpl/niSNYBmGHY1v1F8TdibQ4CexOal1oxVCEsbptuia1EE
	 fSofgIMmAfqjZFFVmTKV5U+yOPGmOmDVARtH91SHCMGCRgwLqvrJxANdVh+lEAB5BA
	 EgVakHvjAJOEw==
Message-ID: <sashiko-outbox-294049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 15:08:21 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("usb: chipidea: host: calibrate the PHY after startin..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-msm8974-hs=
ic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com
