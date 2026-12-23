Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798034542;
	b=hCCkiLzoM9gU0GmqZTno5+ZcCVWCjn3c2LnNVmhznKKA2h2HTbUpisnpx0q13gnBYaxd
	 s2qyTbr2LI4qbDyF8nHey0WhYCLwtuX4hFwN2ChiTY7SLsa3arCucGz7s9E4OE9U0sNCW
	 IPtivKXqdA+W4cncrso8AlYwi1kMnY8WvbrcjL2Fv76047GeWW4hA+OXk4DYSjra3AsCo
	 CfQCmcjyF+mFHBM4KWYEYFng+sbfoAcXPFVOwlHcBc1WrZdPP3OAPcPnsubqb6lh/1BhK
	 Tzl/ajMpPwzJxT1TtXkx1OuHFF9BGAwGnEaHlahMye60z0hiYPFjYAYfuGMsv1KPKag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
	b=GAdUc3ZYzdbyTqQqyzW4k1QZIVNIYe+UuSIQLC/N9wOt7F6KA6VwC+ObdltZUp4ddZnu
	 GJyIHON3t+q+LUKakrdXm5ZenZmnUzFAd/6ZjiGIfqqjFdjKPks8OyLEzeJKymyP3FIGg
	 oBfRQWS1wgRbO7I0qXRCyXCRZrUBKqeoabo+tqU0jE8Jv85R318OGnW6rKOmlgsDLuCPd
	 DqGs67D0TVr638rp0uAdKXTpnlGXB8SbMYmMwCf7PjCG6A3BFxbiFuqDxF6WXcY+gC9Ni
	 aiw/f5zu1sVYQsLr+LXouVNqmhp6pI0AfDnpXa/G/QVkcCi2mDyDrGjebcIbpj/xf2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VRAlTM4h;
	arc=fail smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEDE606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 14:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBEDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VRAlTM4h
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f721f49a7eso11690475ad.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 06:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798034541; cv=none;
        d=google.com; s=arc-20260327;
        b=KvnbwgJ4RCmtnnC4/08y0PMY8Yye7gZ7kERnV39U0ZboT12Z8kSxUJcp9jga+3zwpw
         3bNQV5Y3OSTnFPL9QaKRbZnLSdkObSuTHcHPYR5iL0MXzQMXCahPcEjWtiKjSIC9VE/D
         8MbSdWA7rgqkReCtbLTeS+GpsILMsY5dqG21vOTq9j0tckKJq/U+m3G1YrOm8kgR8E8n
         WQTyZaPjmi08pJCqzNwzvYTxxfSGQMCvH0Lmn1JSCrclTVoyNjO35ABZWmsbdoLr3IiO
         ziFRpxAJftYlNtjNkoCgnIqoxC1/apk4tfRPO2AVp+u8YuWzARnHxmDspkVEw6FzjdmZ
         b20g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        fh=uD2vE3W9ivwqqD3N0U2ntXZ9mdNaD+DNc+Rg+h9na0s=;
        b=hllvzoMt+pBf2p95mfn2TqXGL3YstnhuSuG1sJ3ZguoQIgIYPKLjuANMBYbOi+eR9i
         4X2QgbUIvvpt2auW9WA0bvARZ4y2qg4w3f850vlDqOJepjvXeCaqa4Drttj4fMYygl2J
         WYEIYu5vJDGLxoT5/5fiRQMsJSdP6k+m2+umcqpYElhy/xJCYTKKzqX+D079JejDMNSO
         5cZjRPh6GX2f7GtkRbGq14NXjLGqqQ3CJca33b+0edZ5ubKcgBDJiMtEcBDFDfjTcshv
         2875NF4EEUMggMblm0YGvpAixrlo9H07U/B6K0QBKH/nJNnL4WOGFwRsiiZ3M7Qv4OAL
         ojdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034541; x=1798639341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        b=VRAlTM4h704qtCVzPtYJkok87Smskmms5ts0h4fH2u1qlTTYrmGMmxRrU1xMUUCuq2
         txpWDuaE8yzGt2OBs20atj1yTI4oCDnNKpI6RNYOEraQz8xROf4nsVBO8lkCTuQ9CZe1
         6pyDQnoviY+UHVyI3TEGsCy8kpB4RRYM92YiY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034541; x=1798639341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        b=m6ERzSW69gF2IulrkoMzAG4KV4ggwFtCgVgEWInq2JEYhBPSBVVPNxIUwO8OcMOp14
         jhk9DD1UuZ5K5fYKug0SusLI3WU05ymzYQ9ko7ZxRvyN1elSWJWQI9sNMfuwuNijjFBR
         CL1aaBu7RrQiGBDznkLj5aa4VZsTfFPSViISS+OezqpEk6ZohktBeDUijxGsiNWWsLj3
         G75DmLvLgEiGijeVW7cwXua7JkTmuJaN6A8qiSHdBRsmMnNZJzGRCGQgSvGz+ooboHAA
         phv47/ACt3QYy4ZVC1ara2kO5ouxrO+S3z+T1Z3VQd/TZKWNAdZX2xE8C+D9haDqYeQG
         c5xA==
X-Forwarded-Encrypted: i=1; AL+hErEhajgebPjMCJWcXii1Boumg+eVfBSCtuUBqOFmo4PMo2k3aD3dc7ouOmsr+sNebGknbkgXOxv4TZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY8k33y8heBtC/Lv6KREkgfUZv7CTjwbWTFJtgo00qw6xf+AnU
	i06XGevPyA7OLIjF4wZXulf1IIyIsbrbs1/42pmL49khRO3GcAVovOvna+NCQhYmcnWz3fky8Lz
	/5Zm90BcizSnxPIe71YjsIn2MwHLJPwMif2MUG/U3
X-Gm-Gg: AZFdTZc8R1345Zd6hc1HwD9db4pqkXNhZMhKMwsLXR7b23GUxo1jG13w4NlvUlGo3kT
	tI6UmOl3aMtbSFGAnWNcOFJWLcHbofH4rv4mIBirMXVn0asCoukCKqnlHcKGsSRJwZZtRMTqczw
	68XWMfshsL86aEHIRbrndKaMPW0CcztCR765pJSE1fXce7sc8earKD/eSoN3Gl6nCH56OhTzwvd
	v1T+TetszNGD4phsJ0w1f9rYa1747TdI6MEZg98/Ok7ttPrtuqdfUEQKEd6AVxVOvoma/lPgIm9
	ptbHaGF+Xbp/qXmgB0iaVjxGgRh40/nSZdT/i5jWB4jVAYzR5UuwWV2DvB+uFSZBQDIGZijS64y
	bCmAsqq74WuSamPTb0Y7o7eNZbm8kvCtmCeFxBJ6RFK3ZfepAMHkb9rLhZqwLgVQuYIIMJk/YTy
	fFmpdy+TZx3W3Qzg==
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id
 d9443c01a7336-2f772395afemr45428975ad.33.1798034541248; Wed, 23 Dec 2026
 06:02:21 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219062051.2858761-1-acelan@gmail.com>
In-Reply-To: <20261219062051.2858761-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Wed, 23 Dec 2026 15:02:08 +0100
X-Gm-Features: Aa3M54ompxbjgxMrBBKt1sYCXnhzUkqaNWNfVnH8uYkGOowi7X4orYP7KfsfRWI
Message-ID: <CAMMMRMc7Ozxnk9mm6vKae5xhHYZYK-t2Cvu1Q2F4PCF50rFmyQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] usb: typec: ucsi: stop connector change dispatch
 before unregistering ports
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Amber Kao <amber.kao@ite.com.tw>, 
	Jeson Yang <jeson.yang@ite.com.tw>, Yaode Fang <Yaode.Fang@ite.com.tw>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, Guenter Roeck <linux@roeck-us.net>, linux-usb@vger.kernel.org, 
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:21=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> ucsi_unregister() disables notifications with a fire-and-forget
> async_control() and then, for each connector, cancels con->work,
> unregisters the port (draining and destroying con->wq), and finally
> frees ucsi->connector.  ucsi->ntfy keeps UCSI_ENABLE_NTFY_CONNECTOR_CHANG=
E
> set throughout, so a connector change notification delivered before
> the disable takes effect still makes ucsi_connector_change() queue
> con->work.  If that happens after cancel_work_sync() for the target
> connector, ucsi_handle_connector_change() runs against a port being
> torn down and, once ucsi->connector is freed, takes con->lock in freed
> memory:
>
>   CPU0                              CPU1
>   ucsi_unregister()
>     async_control(disable ntfy)
>     cancel_work_sync(&con->work)    <backend notification handler>
>     ucsi_unregister_port(con)         ucsi_notify_common(cci)
>                                         ucsi_connector_change()
>                                           schedule_work(&con->work)
>     kfree(ucsi->connector)
>                                     ucsi_handle_connector_change()
>                                       mutex_lock(&con->lock)  <-- UAF
>
> Clear ucsi->ntfy before cancelling the connector work, so that
> ucsi_connector_change() ignores the event like it already does before
> the Connector Change notification is enabled.
>
> Do it under ppm_lock.  Every command the UCSI core sends runs under
> that lock, and ucsi_notify_common() dispatches a connector change before
> it completes the command, so a connector change reported with the
> completion of a command in flight is queued before the work is
> cancelled below.  This also stops the disable command from overwriting
> CONTROL in the middle of a running command.
>
> Backend notification handlers do not take ppm_lock, so a handler that
> already passed the check can still queue the work.  This patch only
> narrows that window; closing it needs the backend to quiesce its
> notification source before ucsi_unregister().

This is why, this patch looks more promising
https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

Thanks,
Andrei
