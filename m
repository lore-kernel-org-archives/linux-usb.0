Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249753;
	b=4rNWmenqn8QKqvcD5UnoGmk4IBTWlTOIGsj1CO4G6yCzkfkXAvMORzjOWBjF1bEnU0Fc
	 syuAI8tPyRyX+R0rMPrebuxuc0QYTCYI/EtfFKrP9RJwjquJ/wgYczArPn1/hjpkov686
	 lx466S2oBGSiBv3z+l0NjzgjyOBrmJc+bb3sh6+vR+slKN7OcLMPH+k3UrioApaRnbBSU
	 8R5iG/XkkbO9vvqMcah+HNLyv4SYiYyGLsoKfdDZ1CSqj/6mhmeLqViXU9YxWEaz0WhrX
	 3uF3YacrpZQKmHr/wRNm/T13gRr9QTRbcmiQ/Yuii9dSIfIkSIrLwrCE8EGCxmZkV6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
	b=CsPCJeTlsSYLz0YX/TtGSPSkZWEE6+ZNCndTJ+LG0QbooBiG4mjp/xygBvDf0AMQAN5y
	 mAolfUixbLXAHxN34u4hlfhODO+fsuwIK2F4ITN5qSCscK6aQ4Ebab8dC5szQ/XdpBuXY
	 AFCv8ZCJffwyFZMgEbJEFuXMOibEa2SLVew6YuGkPF4oyMfCagjeKhcmgX+aFm2b2bewo
	 XYEefKHEH/VZnu1LMV4jBcCIuwzEQtXWWum0iTA4V8+dt6vH1RTdUMyEyhAI7xH8DMKwH
	 McxuTT9bviHvhzCnwkxi/cGwlGL80PL+3m7nUcxrSJPUgJFqwusS92MgO+EBl9UIMRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KC7xyYzd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838B5606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KC7xyYzd
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3762325a12.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 04:02:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797249751; cv=none;
        d=google.com; s=arc-20260327;
        b=nJr6HbwL9rmBhPUxuy/ZmOWf/hNzIeOAFYsHlky+VGH6sZTZPG5tKmu5HjkDrg1cXy
         Vvk8Bwz3vCEeotIDF8dgn1XrihWo1krOUuURKtTq9EP9uLAIEegg1GOmrrt6N6P/JvCE
         bhU6zTM4MVrffKjHbr8U7lZ4xGJZp28gxDlL1QEFkhmJ3QbJ8K8AWZPeDi+09vTRBeg0
         qv6lsv/hPaJn7ddwymeMUbg+4qebgna2Xg3LSumxq/tT1+qiYjq8E/7/z87wRBZo6jF4
         2sUE2kLvr6eL+oU57/W7EI6dJCVqbopSFEWb6ok+O1cygyhEgHHs/i6TGaX2REpC7scw
         wugg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        fh=hR24CXWAuy23EkoeoPud2FCHcHpAVPyusII6WacEDJk=;
        b=n7cHAMMwBCM1C3GGT0+6hkU5P6YFDer2L/oCkvyP6C9JQ9WKR0cgnwf3T9uSNjrz/2
         G0bHKhFEuOL9+dkAfLB0MhpdnIStUZetrSrIcRjE1pNnIG7ui/1TGsc8qO01Ya5Yru4t
         2BQ4QCwlkgt9P2zNEpqurSQsKZh9AKgkdq0qfrz8j+ENlnX/3P+fnRn8d7++Wl/ZtCfb
         F6g72OhflFECG+QguQpuiLwUKoFIzcaONkG5BsuYKqB1Ae6dkBjkoZYXeznN5NsxRkIW
         9X87XIOKPma0eZNwN97wS08CwSTaEVxQ8amYiI7GTAvogm7j4Ou31RQ1VXE3Vrw7535h
         IpCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797249751; x=1797854551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        b=KC7xyYzdBoJyhv6FuFSPyI40m+BLVnmBKNWs2a0vbTK9ZJKI6ds6WHF09tLi2tKTfq
         /Datpz+vBFJwonuivB+l6s8AYSfvBWB4R+NGIgh53y+XeJKN2s++Zlo3kodkuy2MkWq3
         98GpTdW1a4CZqZFiKd91RFl65I7aJSRilVKIX7f2nLEw3twSSgfyzRe0iQjc+ri36XwZ
         D9gtNYhJwD76I4mH8FOYn4rXnGEfZ3qtNSva0tuhKRrTeZo4rmR+XRLBDrg2IJOvEVoD
         1FvNbSZEOFuvLbYGKsOK9EY1JOY/7/EFX1mKyA1gxIYs8huzAheR2SIfCvh3EgeGh+Zb
         JSlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249751; x=1797854551;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tl8cpMigcLMl0U1t2lS3tw6zdNsDjq+kGwFPGeuz8ZE=;
        b=rBgGaH+NvhGsZdknFbka8K9kgWhSe0oWEgxs46iDeiyEFROy45jmSFTZr1WBmqA4sW
         JpXxH12/myXeqHPxuHutEYAKH6GwX731nM5Bu0k6/XR3HDS1dflpX2JUxrNm9I8tecao
         5gGAzwnqqHW5BCjUCjCPAk7Wkdx6LHxVvwimTd83UbqJXJmfdF+IoS/gK43ytDD3KzV0
         4W00wIPs8jMZduhwjXNO4vS0+6VFbmkMMOdDpILwnWNsHenjquHI8YpyCTJjTVgf/JFd
         mibvwTVPvbbeBwLgYTiSoZ3TwNE2HWPoWVSgq3GBlyOx0INtVKrV5DgZzSZi6G02wWmQ
         h2wQ==
X-Gm-Message-State: AB4q+uErk4mnkdIVNUgZgSp4+YLZ8mRUtd8rSOTwrTN42JVTHvpEShI/
	Pc9jFKkoFDxQVgnInChVrvJutb2SgN8EaX1LN2lGcbjF4+Bzp5KjKyv41pasVlHI7tz2EMgpzpL
	nrcfcNAIqcg7N+8GE92AoynRMJniygPQycIxt2yIHVg==
X-Gm-Gg: AZFdTZc3MuA5Vx6LkO50UCkHUZnIo4+XFCIYSb2jt9jRwNp0kXFre7fB8EwNs9bbrvi
	AqklqQ8ZIVq5Iafc5yVrqS7150Z234VbrywZux/1PyrJx6oHmLgSvcjXcBMCZFAhJcPEz1oz+Ku
	PsTBW7nh+KPbM1WVxw4ZtTWwE/rxCV6jKggsvvWQs+/ljoPda1ccm/9AoWO80o/e/2625BP7aoj
	Nhj9/ddhQob674jdgm9+rNTHtEyCyP0+7urt8H03pgYeryT29T27o3Hs1SOi36ewYYYloHgA/Kh
	zYw7Hkfx5Q+MJ28MKP/czf6jEfwJjm0sIyzxIWvaGGGqqObwHDEbcBOxLDd+ZjG6aUkwafph0u6
	g/RhsE1C9bCIqHcHDAG6H624IbJ6tOQh2AInz6WnHDiEajHea2D+VVGC+Ka7V8yyvSYISGgsZc5
	vk3rnSJNfsK/dMyVU=
X-Received: by 2002:a17:907:6c17:b0:c2e:4397:7c82 with SMTP id
 a640c23a62f3a-c55e9da1a06mr511254966b.6.1797249750776; Mon, 14 Dec 2026
 04:02:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
 <20261214-hd3ss3220-irq-v1-2-47cf854dcb42@flipper.net> <sashiko-outbox-268463@kernel.org>
In-Reply-To: <sashiko-outbox-268463@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 16:02:23 +0400
X-Gm-Features: Aa3M54pDTMiAKwV9brUABToSSHrefuwJwr4WuvlsqPPtqQ3xXvJFG1df4t7Ztr4
Message-ID: <CAKTNdwFnjhM0+M5C4xL8zSg-t3Wm6sSfx9CKEOYktkApEtEhmQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: typec: hd3ss3220: Clear the interrupt status
 before reading the state
To: sashiko-reviews@lists.linux.dev, 
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] usb: typec: hd3ss3220: probe race wedges falling-edge IRQ
>   before request
> - [Medium] usb: typec: hd3ss3220: hd3ss3220_irq() drops update and
>   returns IRQ_NONE
> --
>
> commit 1dafa449b7e37cb763bdf9c4037e63f153244c77
> Author: Alexey Charkov <alchark@flipper.net>
>
> usb: typec: hd3ss3220: Clear the interrupt status before reading the stat=
e
>
> This commit reorders hd3ss3220_irq() and hd3ss3220_probe() so that
> HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS is cleared before
> hd3ss3220_set_role() reads the attached state and updates the USB role
> and VBUS.
>
> > diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss322=
0.c
> > index f8204b4a9c0ba..e8b93da9f491c 100644
> > --- a/drivers/usb/typec/hd3ss3220.c
> > +++ b/drivers/usb/typec/hd3ss3220.c
> > @@ -278,16 +278,17 @@ static irqreturn_t hd3ss3220_irq(struct hd3ss3220=
 *hd3ss3220)
> >  {
> >       int err;
> >
> > -     err =3D hd3ss3220_set_role(hd3ss3220);
> > -     if (err < 0)
> > -             return IRQ_NONE;
> > -
> > +     /* Clear first, so that a change from here on asserts INT_N again=
 */
> >       err =3D regmap_write_bits(hd3ss3220->regmap, HD3SS3220_REG_CN_STA=
T_CTRL,
> >                               HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS,
> >                               HD3SS3220_REG_CN_STAT_CTRL_INT_STATUS);
> >       if (err < 0)
> >               return IRQ_NONE;
> >
> > +     err =3D hd3ss3220_set_role(hd3ss3220);
> > +     if (err < 0)
> > +             return IRQ_NONE;
> > +
> >       return IRQ_HANDLED;
> >  }
>
> [Severity: Medium]
> If hd3ss3220_set_role() fails after INT_STATUS has already been cleared,
> can this silently drop the state transition and misreport the handled
> interrupt as IRQ_NONE?

True, but quite far fetched. It requires an I2C read to fail
immediately after a write on the same bus to the same device
succeeded, and the result IMO is not worse than what this code did
before. So I'd rather not special-case it, as the complexity of
retries would outweigh the benefits for this super-rare edge case.

> Previously, an I2C read error in hd3ss3220_get_attached_state() left
> INT_N asserted so level-low IRQs could retry.  Now INT_N is already
> deasserted, leaving role and VBUS stale until the next event, while
> returning IRQ_NONE makes irq_thread_fn() count it as unhandled.
>
> > @@ -512,10 +513,6 @@ static int hd3ss3220_probe(struct i2c_client *clie=
nt)
> >       if (ret < 0)
> >               goto err_unreg_port;
> >
> > -     ret =3D hd3ss3220_set_role(hd3ss3220);
> > -     if (ret < 0)
> > -             goto err_unreg_port;
> > -
> >       ret =3D regmap_read(hd3ss3220->regmap, HD3SS3220_REG_CN_STAT_CTRL=
, &data);
> >       if (ret < 0)
> >               goto err_unreg_port;
> > @@ -528,6 +525,10 @@ static int hd3ss3220_probe(struct i2c_client *clie=
nt)
> >                       goto err_unreg_port;
> >       }
> >
> > +     ret =3D hd3ss3220_set_role(hd3ss3220);
> > +     if (ret < 0)
> > +             goto err_unreg_port;
> > +
> >       if (client->irq > 0) {
> >               ret =3D devm_request_threaded_irq(&client->dev, client->i=
rq, NULL,
> >                                       hd3ss3220_irq_handler, IRQF_ONESH=
OT,
>
> [Severity: Medium]
> Can moving hd3ss3220_set_role() between clearing INT_STATUS and
> devm_request_threaded_irq() permanently wedge falling-edge interrupts?
>
> hd3ss3220_set_role() performs sleeping I2C, role-switch, and VBUS
> regulator calls while client->irq is still disabled:
>
> hd3ss3220_probe()                 Hardware
>   clear INT_STATUS (INT_N high)
>   hd3ss3220_set_role()
>     ...                           attach/detach sets INT_STATUS
>                                   (INT_N pulled low, IRQ disabled)
>   devm_request_threaded_irq()
>     qpnpint_irq_unmask()          <-- clears LATCHED_CLR; INT_N stays low
>
> On falling-edge platforms like arch/arm64/boot/dts/qcom/lemans-evk.dts
> (IRQ_TYPE_EDGE_FALLING on pmm8654au_2_gpios), qpnpint_irq_unmask() writes
> QPNPINT_REG_LATCHED_CLR when enabling a disabled IRQ, discarding the edge
> that occurred during hd3ss3220_set_role().
>
> Because the HD3SS3220 holds INT_N low until INT_STATUS is cleared, no
> future falling edge arrives, leaving the port with stale role and VBUS
> state and permanently losing further interrupts.

The hardware is pretty clearly level triggering, so I'm unsure how
well lemans-evk is working in the first place, and I don't have that
hardware to test myself. I'd rather suggest fixing the DT instead.
Adding Krishna, who added the trigger mode in lemans-evk DTS.

Best regards,
Alexey

> Requesting client->irq before clearing INT_STATUS and calling
> hd3ss3220_set_role() would avoid this unmonitored window.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hd3ss322=
0-irq-v1-0-47cf854dcb42@flipper.net?part=3D2
