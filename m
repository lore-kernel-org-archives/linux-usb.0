Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291205;
	b=GweSGzcrvb7mFOEqyNwbawDHp64yY+aRcINAXI9fXIwJgHnDx3sjmjATMJS6skQtn+A2
	 jW8CCC92ILWWSMobkYB5CvMqeVCeumNMuIY6Cj+99UahfYuZLGe8ZMB5GnjWuw5e1xEie
	 WmZeqMJxpOjnh9gXvduOfdSLkBhs4wEkvOc1GzHKvOQ7SLrvFX0iqp4m6O6edb5gEZqpY
	 osbldiNfMWxOXpgnH/Ww5m3h6Hy26y3assZHMWWVp19P60SCiu0MXUwY/AAYtjDCP4c8l
	 E16hCoau6VhdPzk/V53ZL4bwYV3GSMDSUyCzmbQxA4U8ShCTcoQfyN15nYwd6Yl9w2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oTsTjMr3qA9ggLUTy09bradJkkNbRgQAxwtsy2Vo9GA=;
	b=AzfjiGl/rTkIvgGGvX18APs79w/dXRMT31mjCo/TWUmKcC2u9FkAOV0HRyzLnZa7X1Xa
	 EyVYijke0nehp8z/WVJBvGl0M5yLzO7MdhUjPxl8ou+aHDJKBCi7SFav1tlAfyETYfKsV
	 nPAKezxCwT/x6dgyISVIyhiznMZQPFFhnxoFns/+HLUT4ptWow1JTfZayrmANnNAOW4MP
	 3SBELhTJ022ETXEyH/izlVEl27L/pFDIPTtMl5bLdsfqneyMy04OQBxyMxNY+se8vZPnD
	 WzHO4hTTBpc3nZQlM39G0edloZr0qH2QP6hFcTOflpl4ziCQde8avZ+9nGRglmOmJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9ObsTir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41662606A31A;
	Sat, 26 Dec 2026 13:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9ObsTir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9C11F000D9;
	Sat, 26 Dec 2026 13:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291204;
	bh=oTsTjMr3qA9ggLUTy09bradJkkNbRgQAxwtsy2Vo9GA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9ObsTirX0rjmrOt2DHPZnbn8NILlInTEGV6T7Cc/PwoWu0QnuFBxgfSfpFQ6uto+
	 tJeF/G5QYoC2jMw1G1SQ/YcwdGrwDNpB9gcpmKhNLrvioIBLbS9GIcXBKUAs/m+pA9
	 MGD114Jd58Mkp1D8tuAyyNIKw8mkAYImCiuylEGwC0lSi68zxNkmtIJSfKehrwsa3h
	 ss7xTMy/eiuCQW8PszlRI1/owlIN+mZZRqq//OYvOpHeEUZxFm7zREFDk7yF/qBuLm
	 DSjdafazq/ZR8fjb7a+8a6ufqfEWR9rw8j7JiWOxKFER9bXDygHM6QoqX+W8/otT3l
	 W0nZ3oV55LoPQ==
Message-ID: <sashiko-outbox-288961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: gate xo_clk in reset and
 system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226130827.25702-1-lnicoara@thinkoid.org>
References: <20261226130827.25702-1-lnicoara@thinkoid.org>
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
Date: Sat, 26 Dec 2026 13:20:04 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] usb: typec: ps883x: unsafe xo_clk gating in ps883x_suspend()
  on active ports
- [Medium] usb: typec: ps883x: hibernation restore enables xo_clk on
  reset retimer
- [Medium] usb: typec: ps883x: ps883x_resume() error leaves in_reset
  false with clk off
- [Medium] usb: typec: ps883x: Type-C callbacks race with
  ps883x_suspend()/resume()
- [Medium] usb: typec: ps883x: unlocked ps883x_reset() in
  ps883x_retimer_remove()
- [Medium] usb: typec: ps883x: unordered PM xo_clk gating breaks USB3
  suspend and wakeup
- [Medium] usb: typec: ps883x: ps883x_resume() breaks hibernation
  restore and skips recovery
--

commit 9a84bdd68d81ecd8c6b74ba45383a45d98d6267d
Author: Liviu Nicoara <lnicoara@thinkoid.org>

usb: typec: mux: ps883x: gate xo_clk in reset and system suspend

This commit tracks retimer->xo_clk state to disable the clock during
ps883x_reset() and re-enable it when leaving reset in ps883x_configure(),
reuses ps883x_reset() in probe error paths and remove(), and adds simple
system sleep PM callbacks to gate xo_clk across suspend.

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 988c7a6b259ef..1305bcedd127b 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c

[ ... ]

> @@ -569,16 +604,37 @@ static void ps883x_retimer_remove(struct i2c_client=
 *client)
>  	typec_retimer_unregister(retimer->retimer);
>  	typec_switch_unregister(retimer->sw);
> =20
> -	gpiod_set_value(retimer->reset_gpio, 1);
> -
> -	clk_disable_unprepare(retimer->xo_clk);
> -
> -	ps883x_disable_vregs(retimer);
> +	ps883x_reset(retimer);

[Severity: Medium]
Can ps883x_reset() in ps883x_retimer_remove() race with an in-flight
Type-C callback on retimer->in_reset and retimer->clk_enabled?

typec_retimer_unregister() and typec_switch_unregister() only call
device_unregister() and do not drain concurrent typec_retimer_set() or
typec_switch_set() calls.  Because ps883x_retimer_remove() does not hold
retimer->lock, a concurrent callback can enter ps883x_reset() at the same
time:

CPU0                                CPU1
ps883x_retimer_remove()             ps883x_retimer_set()
  typec_retimer_unregister(...)       mutex_lock(&retimer->lock)
  typec_switch_unregister(...)        ps883x_configure(..., reset =3D true)
  ps883x_reset(retimer)                 ps883x_reset(retimer)
    if (retimer->in_reset) // false       if (retimer->in_reset) // false
    ps883x_disable_clk(retimer)           ps883x_disable_clk(retimer)
    ps883x_disable_vregs(retimer)         ps883x_disable_vregs(retimer)
                                            <-- double disable

This causes unbalanced clk_disable_unprepare() and regulator_disable()
warnings, or lets a concurrent ps883x_configure() re-enable regulators and
xo_clk after remove teardown.  Acquiring retimer->lock around
ps883x_reset() in ps883x_retimer_remove() would serialize teardown with
runtime paths.

>  	typec_mux_put(retimer->typec_mux);
>  	typec_switch_put(retimer->typec_switch);
>  }
> =20
> +static int ps883x_suspend(struct device *dev)
> +{
> +	struct ps883x_retimer *retimer =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&retimer->lock);
> +
> +	ps883x_disable_clk(retimer);
> +
> +	return 0;
> +}

[Severity: Medium]
Is it safe for ps883x_suspend() to gate xo_clk on an actively connected
port while leaving regulators enabled, reset_gpio deasserted, and
retimer->in_reset false?

For idle ports, ps883x_reset() already disables xo_clk, so these PM
callbacks only act when a port is connected.  Clearing clk_enabled while
in_reset remains false breaks the assumption in ps883x_sw_set() and
ps883x_configure() that !in_reset means the retimer is clocked and ready
for I2C access, and does so without checking wakeup state or ordering
against dwc3-qcom.  Tying xo_clk solely to ps883x_reset() and
ps883x_configure() already solves idle-port clock pinning and unbalanced
regulator disables without uncoordinated connected-port PM callbacks.

[Severity: Medium]
Can Type-C callbacks race with ps883x_suspend() and ps883x_resume() once
retimer->lock is released?

On Snapdragon X1E80100 platforms, pmic_glink_ucsi has no PM ops and
dispatches notifications onto non-freezable system_wq (and UCSI uses
non-freezable con->wq), while the bidirectional OF-graph link to ps8830 is
relaxed to SYNC_STATE_ONLY and provides no PM ordering.  Because
ps883x_suspend() records no suspended state, a callback running before
ps883x_resume() can access the unclocked chip:

CPU0 (suspend)                      CPU1 (system_wq)
ps883x_suspend()
  guard(mutex)(&retimer->lock)
  ps883x_disable_clk(retimer)
  // lock released, in_reset=3Dfalse
                                    ucsi_handle_connector_change()
                                      ...
                                        ps883x_sw_set()
                                          guard(mutex)(&retimer->lock)
                                          if (retimer->in_reset) // false
                                          regmap_assign_bits(...)
                                            <-- I2C access with xo_clk off

On an idle port, ps883x_configure() running in the same window sees
in_reset true and re-enables all six regulators and xo_clk after
ps883x_suspend() has already returned, leaving them active across suspend.

[Severity: Medium]
Does running ps883x_suspend() in the normal .suspend phase cut xo_clk
while dwc3-qcom is still suspending or holding a USB3 wakeup link?

Both ps883x_pm_ops and dwc3_qcom_dev_pm_ops use normal .suspend/.resume
callbacks with no managed PM device link between them, because the
OF-graph cycle link is relaxed to DL_FLAG_SYNC_STATE_ONLY and ignored by
dpm_wait_for_consumers().  Since geni_i2c_driver probes asynchronously
after platform devices, ps8830 sits after dwc3-qcom in dpm_list, so
ps883x_suspend() disables xo_clk before dwc3_qcom_pm_suspend() finishes
and dwc3_qcom_pm_resume() resumes the QMP USB3 PHY before ps883x_resume()
re-enables xo_clk.

Independently of ordering, usb_1_ss0..2 in hamoa.dtsi are wakeup-source
devices, so dwc3_suspend_common() retains the SuperSpeed host link in U3
and arms ss_phy_irq when device_may_wakeup() is true.  Unconditionally
gating xo_clk cuts the retimer reference clock in that active wakeup path.

> +
> +static int ps883x_resume(struct device *dev)
> +{
> +	struct ps883x_retimer *retimer =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&retimer->lock);
> +
> +	if (!retimer->in_reset)
> +		return ps883x_enable_clk(retimer);
> +
> +	return 0;
> +}

[Severity: Medium]
If ps883x_enable_clk() fails in ps883x_resume(), does returning directly
leave retimer->in_reset false with xo_clk disabled?

device_resume() logs the error and continues system resume without
unbinding the driver.  Because ps883x_resume() does not call
ps883x_reset(retimer) on failure, later ps883x_configure() and
ps883x_sw_set() calls see !retimer->in_reset, skip clock re-enable, and
issue regmap I2C writes with xo_clk off until a full disconnect resets the
state.

> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(ps883x_pm_ops, ps883x_suspend, ps883x_re=
sume);

[Severity: Medium]
Does DEFINE_SIMPLE_DEV_PM_OPS() break hibernation restore when a port was
connected before hibernating?

SYSTEM_SLEEP_PM_OPS() wires .restore to ps883x_resume().  During
hibernation resume, the boot kernel's ps883x_retimer_probe() calls
ps883x_reset(retimer), asserting reset_gpio and disabling all six
regulators.  When the hibernated image runs .restore -> ps883x_resume(),
it sees restored retimer->in_reset =3D=3D false and only enables xo_clk,
without re-enabling the regulators, releasing reset, or reprogramming
REG_USB_PORT_CONN_STATUS_0..2, so subsequent I2C accesses fail until a
disconnect resets the driver state.

[Severity: Medium]
Should ps883x_resume() handle hardware recovery after both hibernation
restore and regular suspend/resume?

When invoked as .restore via DEFINE_SIMPLE_DEV_PM_OPS(), ps883x_resume()
drives xo_clk into a chip that the boot kernel left unpowered and in reset
without re-enabling supplies or restoring registers.  On regular S3/s2idle
resume with !retimer->in_reset, it also returns immediately after
ps883x_enable_clk() with no clock/PLL stabilization delay (unlike the
settling delays in ps883x_release_reset() and ps883x_configure()) and no
register state verification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226130827.2570=
2-1-lnicoara@thinkoid.org?part=3D1
