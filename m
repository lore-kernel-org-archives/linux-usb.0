Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360630;
	b=UWz3mu3XPB0FPnB2yakgebdC/etWBmcfFJM4Q4sv5VadA40CBT2XrtsSCONIodT+w0Gn
	 r1EfQ8OI0h3zfYFSfhGViztkPp0/gratqhFxfLqMLo0V2JJWYom/6ij300ok5ZSlOIODa
	 hQyFO1QI9zmsHWHLDrN9g/JVKJVyF5T0WOx+RpEh9umsF67TQ0gk8YfJchIh6VoV+Wf6s
	 ocKs6dTnPqYYk/ToQhXK/gWKPz0JTOtBrY/m66+Zr54R9FIGWuqIZhJSJZLFw/BaXJ83g
	 U+9aIDnOq8lv5AzOZeugtODtChWcLxuQ6QcdsDExCl9a6BrdafplNVzLfuq/TCsEo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YSN92P9fpxo4iA4iyH1UhvGloG0WPm0T65tNzoATKXg=;
	b=npEfCat026vMebwqBo6MZZyqNM/VsN+JvD1FpjaIG96CjmBOtvbYRv0JW1mgOR0YEdk3
	 kIysDu1pvV45W3CycEAOrkABVkiJRsY8T7fijXTz6KeRRHZ5qXznda3b1PmKQsLNpPi2q
	 pVfEeTKgtHyzXvwoabX1qezUBvAN6oDrOazfQVO+x95USmNdiyfZE4SIXPpQeT2QUsRE3
	 ePKrhgUnH2u2zct9MSiKeyhMqQQFRKVWZEUkRqrm75BXswqJLUQ7B80fnnsjHteJSSvUr
	 No3dAk/0Mz//OP/fgxwabk/B/vjShOwZ060YqPZZIi2zSxgyKlrr1ZymmA61o5NCN2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1ZjAubJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A927606A31D;
	Tue, 15 Dec 2026 18:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1ZjAubJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000631F00936;
	Tue, 15 Dec 2026 18:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360629;
	bh=YSN92P9fpxo4iA4iyH1UhvGloG0WPm0T65tNzoATKXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1ZjAubJdOEvzajjEwSmmG2ajSPEW8ygOr5oyzIjReEbsAx7DTXQDGuWJlftkDtgI
	 KxAA+V5qLlRgvMWzuJq90P2Y55kJ51FI/Pi6KyOpBWR9HPbGOVBodLaZV1LhPi23RA
	 UwgmckQII5xzVMw0bcXh7BDInQqn8sEuX2Qs4lHq/+KyTMuZiEQdxGbXnMnu3nRQvB
	 Tnjfq4fsy55Y4R8TGSyagXurW92OCzLKJkllWZhwqj/rNxPJpLTMcRQlMyvAsC/zPC
	 iLYTqa5CW4Alnhi0O/uhBuh48sXKZ2vEnrZ5Wr2XOCM1e+U0qUzdh9+oMlQ8dO18pi
	 03MemHYGFGSjw==
Message-ID: <sashiko-outbox-271277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: usb: ci-hdrc-usb2: allow
 required-opps on qcom controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:50:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: define required-opps at top level, not inside
  if/then
--

commit cd726facd380cb9d42c5076f5fdfa1fd26ce7077
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: usb: ci-hdrc-usb2: allow required-opps on qcom controllers

This commit allows a single required-opps entry on Qualcomm chipidea
USB2 controllers so the VDDCX corner requirement for HSIC instances can
be expressed on the power domain.

> diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Do=
cumentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
> index 54c8fd070b12b..8885f68876bd2 100644
> --- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
> +++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
> @@ -103,6 +103,8 @@ allOf:
>        properties:
>          clocks:
>            minItems: 2
> +        required-opps:
> +          maxItems: 1
>          clock-names:
>            minItems: 2
>            items:

[Severity: Low]
Should required-opps be declared in top-level properties instead of inside
the allOf if/then branch?

Documentation/devicetree/bindings/writing-schema.rst requires defining
properties at top level and only narrowing them in if/then blocks.
Declaring required-opps next to operating-points-v2 and setting
required-opps: false in the else branch matches how ulpi is handled here.

Placing required-opps between clocks and clock-names also splits that pair,
breaking canonical property ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-hs=
ic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com?part=3D2
