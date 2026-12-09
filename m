Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827674;
	b=Cy2lGXuzU0HI27tEBrkdWLJS8Py56IAQRZpVw5mXLCYXWHQXwMCOGCIefmFwXK2UzUUX
	 aCuGc/WLPs8XdCL35LIvXgmdNr1ghcsk2Q/OXfHiEuOmZI7jm64jcC+WxH4f1ez+GjBiq
	 RiV9G3T4m+dw603SYJYifE9w9wuumY2+L0OOwxVKdROn2r/4jHii+LiMx9z6Qp9lH14WJ
	 Lb+KHHVrNoP2UwbE3K8In7SEjJHalv7YaK19w7uNsyqJXHFYOzFG1iH8qvC++6H/iZOy0
	 eama92JdeRoqVgrdOrFI/OD6zcX6rrq0YZ7m+DmrX4Tkdk/PGQL4UNTmiCiqJ3P0Prw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NDry2U0o3OOlv+AaUh1YYZcdv24QygnanZZdTHtjOYQ=;
	b=YWejYchKdX5lGu3EXCLhlBYv80ujGCG5pwUe77BgxWRnNdCkffKSCWV5bLP3td18IYDm
	 L2IfN34f1DCdLB9DSQfmU+5SeoQ3UkcokGeFVZ4yMmjwJt6jGsyHQS9bRrtk79Yahu+FB
	 oWrPZ6VaQdoBLNnZbc3D6qInZzmWORlLaxYbj7szmFZ2fFjAbX7/raNpLUeUCJadBxoRJ
	 7Bn+lcF8xGfazk3GkjkrP2urnFWxgQZnrxLhyiFlKypzhcNKyC66cfnXddB/Z9yBqgglX
	 FYL2ireyGPif8DJ15onCethNCl6UNWHVJIMEwKXvc+a2gdnIH4hhbErBwpOxu//BMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNq1FAFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DAB606A338;
	Wed,  9 Dec 2026 14:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNq1FAFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592501F0092B;
	Wed,  9 Dec 2026 14:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827674;
	bh=NDry2U0o3OOlv+AaUh1YYZcdv24QygnanZZdTHtjOYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNq1FAFAOV3P4ybqxjfVaQe2r+fc40AbBJ0jwiPU+BFRl2bVZ7wjUTnpZIvUSDzB8
	 /t/j+bE66mDtEvuiv/hWSWqOTQ0mqvdNZgmYxFdOQIWS6+8zFi7jdn7he4KmQVCd9I
	 5gpxopE5SOifs1bBKzMACJyLHSXePU6DAUSfhQIrGEDSd1WakUaOaAtS/2McVUQgCe
	 87FI4ethSMIXt9+6eIe0zzpW2RXNWV9hbC++6yOr0wecTquLDqe2n1NYfIwGLdzipJ
	 qG04k0zuULLAX9Z3XB1/MHMFZbsecvNruUF2ReSxHPj+4h/Pd/jWSN0zEBbaUAiOfh
	 9ELjA+VxiFylg==
Message-ID: <sashiko-outbox-258967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/7] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-2-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-2-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:47:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: dwc3: qcom: commit message contradicts dwc3_qcom_suspend()
- [Low] usb: dwc3: qcom: missing Fixes trailer for a4333c3a6ba9
--

commit 1ca8f30c7fe29a3f93dcb71571d91852c83f0310
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

> usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
>
> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
> clocks. If clk_bulk_prepare_enable() fails, it returns with them
> disabled. The next suspend returns early on is_suspended without
> re-enabling them, and the next resume disables them again, so every
> failed resume leaves the disable depth one level deeper and host-mode
> wakeup is lost for good.
>
> Re-enabling them on the error path is not safe either: the
> level-triggered ss_phy interrupt can stay asserted, and the handler
> can't make progress while the controller is not resumed, so it would
> fire continuously.
>
> Track whether the wakeup interrupts are armed and make enabling and
> disabling them idempotent. A failed resume now leaves them disarmed and
> balanced, and the next suspend arms them again.

[Severity: Low]
Does the next suspend after a failed resume actually arm the wakeup
interrupts again?

When clk_bulk_prepare_enable() fails in dwc3_qcom_resume(),
qcom->is_suspended remains true.  The next dwc3_qcom_suspend() returns
early on is_suspended before reaching dwc3_qcom_enable_interrupts(), so
the interrupts stay disarmed until a later resume succeeds.

> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

[Severity: Low]
This fixes a bug in dwc3_qcom_resume() present since the glue driver was
added.  Should this include:

  Fixes: a4333c3a6ba9 ("usb: dwc3: Add Qualcomm DWC3 glue driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D1
