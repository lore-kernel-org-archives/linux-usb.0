Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360686;
	b=jRMRNL7Tcv6o0fVKLz6/nFjdcvdrj6tYCQCfi+EuHVNsWZruJCzcXx+tOChrxOf7JaZR
	 H6oUH/QkVOvI4/sIPVPOUxeJw3afNdaY3s/vE2SovaMrFHvQ1ep1qKPVgGHuzSOLeer0G
	 b56YaGZ2VcOAAO6uhnG+CGOIezgzIebZpcrfI4O3lGqQZ+K+/IouUAoQKpS10G5HH7Vl9
	 MVgJBv1O1Fwuu6XWnLFH8hZvTW07UDaMoo/pAQYtaqqGtHHSFyTI1epa4ysDy1e5RpIh6
	 f8P44WRznxlWCRVZCQnLZg5yg9qFOnbyf7fBe8NUBTK2R/u9U6M2us8YmMUNXP4JzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g4MRi2VV+meu2Y3vDwblp8cXJOzh+xDex8T9kfpLnFY=;
	b=b91U1/7rQOiSnK8GAHtAnxVgjQOtBjEOtsjkEN2RtZ1+RzssPcb1QXJ5CJHCNt7v/7PM
	 HsfXb53cK70lV4ua58XBAEH5YzRl8rXy+RjIyGzqXWI2XZmiKndgBa1CpGAWm5STat7w/
	 YB/BD8xaTTM8DFDwP+yAoVHn3eSB3EMsJL+o+OAX+K+hvxdnW1MS4oL1aWVe+COtPdiRn
	 47JZKNuYaJ8bL41gZT4y7MgFRscoZPWEi/lZ4rY23D8fGil5xDPbsahYPXh3PHv+b6vsU
	 xZIiacpU48jEFn8IlWKwupW4PckySnSOZqY3Q3lulK8+9HvmXx5j2yDE2F/T3393wlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L8XHbx/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABAB606A31D;
	Tue, 15 Dec 2026 18:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8XHbx/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1CA1F00936;
	Tue, 15 Dec 2026 18:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360685;
	bh=g4MRi2VV+meu2Y3vDwblp8cXJOzh+xDex8T9kfpLnFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L8XHbx/yo52fNEtCbk26dBTx4Pg+IleVxJ5YNl0XDT/62y3g7svJ+peRbuZN7NCzv
	 Xr5OlfUZ21JC2MTye/baFjvUIM/+q5Me5RlkUrk9/t18ddNOgEe8usUD4a9a9nGBzx
	 DcIYiz9jpYcjc+lzlGRJNeI8tWTDlPDsnToD9mj1HZJAtaKzrzol55sBaQNZZqDhuP
	 Bb0RDuTfQzICmeV7A5I0C3TYO9v8mHGB4fRiuE7HAXOVUCLElcFwDtMCS66xgCxp7f
	 +NlFnWud2Z7XmH+PSd29fGa+XUZV7V4CseL7nVh0ZKyfWtPpucNBflDDLjWMB74FSz
	 36zmSC2g+qyxQ==
Message-ID: <sashiko-outbox-271278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] usb: chipidea: msm: keep the glue device from
 runtime-suspending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-3-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-3-0e15b4f3ce6c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:51:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: chipidea: msm: missing Fixes trailer on bug-fix commit
--

commit a1cbd587831516a9f59477f3070f174fb8f66f29
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> usb: chipidea: msm: keep the glue device from runtime-suspending
>
> The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> and nothing holding a usage count. The ci core child does not enable
> runtime PM, as the glue does not set CI_HDRC_SUPPORTS_RUNTIME_PM, so it
> never keeps its parent resumed either. Right after a successful probe
> the driver core's pm_request_idle() runtime-suspends the glue, and when
> the glue sits in a power domain - the HSIC instances live in the
> USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> underneath the running controller. The EHCI register file reads back
> zeroes, an onboard hub's connect is never seen, and subsequent bus
> accesses into the unpowered block wedge the interconnect, eventually
> taking the whole SoC down.
>
> Take a runtime PM usage count on the glue for the lifetime of the
> controller, so that the domain stays powered.
>
> Implementing runtime PM for the controller (CI_HDRC_SUPPORTS_RUNTIME_PM)
> would let the domain be turned off while the bus is idle, but it
> requires low power handling for the PHYs, the HSIC asynchronous wakeup
> interrupt and restoring the controller state after the domain is powered
> off, none of which the glue supports. Keep the domain powered for now
> and leave runtime PM to be implemented separately.
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes a runtime PM bug where ci_hdrc_msm_probe() enables runtime PM
with no usage count held.  Should this include:

  Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue =
driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-hs=
ic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com?part=3D3
