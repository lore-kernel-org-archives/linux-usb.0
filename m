Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981221;
	b=MWkyC02mNo8eLQ4S1gTscJz2Miaq/+pD6BrHdMbaY7GeY7QEmtt4tCtm+dyGe3D084Xe
	 ph5RUC7LU48sCb9V6uGy+eJ3T9mQj78L22FWu4E9rOyIImoO5dkGvnOfG0euis0ZJeIPM
	 oVK6QQtFbOutQmLKTTmYO1T5s+VKpUr7SeZ3/jsbtpXzZ1QV3lVAwIjXqT40pH/GB9mHB
	 a2gtpsJv7TSMVtnqmJCBkXrS11FIpkqmK6+uEUYbN1rMGkENovl3SroVPBFM2Md/X2gw6
	 sHq778jzWtvjBPpgNptETxKrT8Ny9wKrqgam8FLQklkSm04MjbqYrARCv8PpTYxRtxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
	b=rHAg9tIpGCTIur5/fxi5yhiZQiqgEN0s7mbx6KS4kuyiC6j7r03dNt+F7Qq4zUWX4yvt
	 fAd/kHUAb2tF8MdBYGfMzoQn9SCRU5hYaPR6Pm3vYxvAFl7YDukCV8WVd04dQ76jIyO9k
	 aJq8ky+s7XQXaRgrFOLea3hZfkUOefMXdNgo/hjJ25XWj+mmZ8oWo8mwU0pUsOUFbUBtX
	 jcMo0rOocHrSYyrvCNPdi9AK0Eev65ouWCj1i+hYsmn+4TvoUaoe3Bn65NRa62JeQGhGk
	 JMc4c3d2UgC2G5SUD2dZcgJn1CmNXvHj7dhMSztj7Ji03tTKRIaP8i2hp1jjwjKfzCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y9yXRZSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E473606A681
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E473606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y9yXRZSN
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso367390a12.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981221; cv=none;
        d=google.com; s=arc-20260327;
        b=DUIoITElXcHQJ/e/Y9BEMfTZ7tp963y8E3LvMqV/PIP3HTHaAW8Z14yH/TQja4tWtD
         5XjYdZgtYSb43ZtaDbVWpR+GoRT9JoiQ/HNYV7Fd6tfur4TzSTDyoX63j5DkQrtM0rZv
         xuLhDQD1llSufHdTYcofRY+PUkv5J8VR4NowTtewCOPGqFdudwufr8VZuSDnVd8lTLES
         tKjf92t0n8o8m2QQ+L2KNhMrxIwD/OHkSpqdawxKrNaQqTGWJhd1FY0pdZ9tor9IddU9
         n79ZlUEfW30N5+/681SzpkEv+2r3jbN35HTDcW1ZlNsUCJKAR2Yq0Qalq8ueOjXivg+R
         4L3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        fh=eMht+5uuTMFZdjGaC6cNSxI9jos2OyTsQQZ59+icEfE=;
        b=IKxYlmRp4cljBpnhwTICzgFbgHwCK/fHXZAsEYEIjXYp2KwGgfIrDUi2g5+BI99KNz
         b6JjWec1NW5i8jEjjWHvxHEd4+74g7/HGvk9hhldGLbv+vc7GCnSTp39tbyU+hSo0YYR
         ymIgJ7fVrUxQGXF9SOr8fxtTf3zjkUzaxsjJWXefUGjF1QQYrHtPJXqOHeeHN3HAHXzH
         ErihzKFCOmiGsCYcPGN8RYP2P8flYca14/JhNk12PKUgRCds0ypzoP39sqhX3n7Grk0H
         ofToaDClKLsHlOvhcE6HG//NESIevYuLuMgd8wLHXb6Viwn/cFdnwTKPWeKqSBOtR3xK
         AJOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796981221; x=1797586021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        b=Y9yXRZSNqcvarfY2FVKnWIGsw26MBVTxKyKN2Hl3qS9UZ9YhdpUZz6Nhm20dcoQki3
         iS+7iJDy+4sMwyyySkpwaWfU0XVFqyakCpBCvJqSmqeXAYkWpfjwFGJLWvTW8ld25i2o
         Taz1Ww/vtaJW3Le+bUg8Sk17F3xRnNB9w8prw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981221; x=1797586021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0htCctgWKdhnCyHxyuRlqxOl51UKVkScIbWz43DalE=;
        b=WVzJnWkyjnAGk1cBDIaBoZDk9qwv/O/4mokYu2jQaPbkCMMhE9Pf7nhnjdx9YZnxo0
         5RmSZ2/7/XXi3XHwBqoGBNs+ssZTqEUYNNU2i3Uz1BAnuRv+nyURkcHmCXFSsHnGxx/J
         WJK0jSYXMHNL7rvixENHTvwJB1QXcWTzkV8W6g5LQG8gAZBRYDoZoZ3aiZeQqcocpD1f
         uBxvzQ/5p8t4p/9KOK0sgpOUdwXsXz73X4IzDg4WeJofvh30+08+v44IWnshaDGucvxC
         nNujvRfmVDhvsXOLcukVwQHO4RlTO+NcAYhrHmSrBUGDmX9zrsMKML+a7oZ7I1LIB4OM
         Fadw==
X-Forwarded-Encrypted: i=1; AL+hErFFzZMC8BnO5eP+UnKK1k2NWSsQNbs/TeyaNnZsium17u8ChmLn2LyCJNBd171WLeYfY9s+2MeoKDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJzzRH6C6ZY28Qzdv0l43rXf7pV7g6OaZaaOfXOoimsOFtacpT
	K53X4XvO/DmDlJipoNdC4S+6pzKDSBWcAuEHl7j0fgQBVL1kG7kgp6iKQTAETB8JamY8qcZfYEm
	bw3MCLa5OFAjp5LnFWplURwMQRkcAv/38k9URPj/C
X-Gm-Gg: AZFdTZc9/7Hey6yOwiSmpjdUNI5gXxKNt0fJdXCL+6SfsIvULpMH6tNlxBMthvyaCnR
	rXko2xm+t6+2aP4C5Hk1hSyY9T6x7GKG+/6p28JRgYlnxdWbaYOQurbjZniVK3ar7VUTgbCbYum
	0whP1VN2ciSNpJO25gAjbxzAeP9kdscNzv9TMAU5fMM0ySgBSy4GJttODwKc7K7JEWVEbXJn/4V
	EXeQEAXmzFhwY4REjdDcPsxgQ3lz4Vb8xTkGUpy8aohy3N3FSDJGCHoR9UBtVDy67WgKxlHR94y
	VIApsyKC6s8/XtYljjHwq+0hKI7hWDKOwhFNN2VI/A92ivD1hx2AVD7vpMa5VP+bJgwAEjWzok9
	4BWbLaxG2JH2n9GJ32n5lUXm6b20p/VoEgkH4dBzm8J/cKa4Mj6CEEWag9xdZjlLFvZvfnbNBaF
	KCtwimOslDLriIuQ==
X-Received: by 2002:a17:90b:4c09:b0:3b3:ffa8:6bc5 with SMTP id
 98e67ed59e1d1-3b8ba8b1916mr1878441a91.60.1796981220662; Fri, 11 Dec 2026
 01:27:00 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210051740.598462-1-acelan@gmail.com>
In-Reply-To: <20261210051740.598462-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 10:26:49 +0100
X-Gm-Features: Aa3M54ogjIdbqEuCK4ClCcNNOksL0iLWi0SsJ45vVphxC27rhY7zvjv6mbA6t3Y
Message-ID: <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, 
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, Jameson Thies <jthies@google.com>, 
	Shunbo Shi <shishunbo@cmss.chinamobile.com>, linux-usb@vger.kernel.org, 
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:17=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove()=
,
> which does cancel_work_sync(&dp->work).
>
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
>   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
>    cancel_work_sync
>    dp_altmode_remove
>    device_release_driver
>    device_del
>    typec_unregister_altmode
>    ucsi_unregister_altmodes
>    ucsi_unregister_partner
>    ucsi_unregister_port
>    ucsi_init
>    ucsi_init_work
>
> The altmode work itself does not show up in the hung task report
> because the trylock/msleep loop keeps scheduling.
>
> This is hit when ucsi_init() fails after the ports were registered (for
> example on a PPM command timeout) with a DP sink connected. The stuck
> worker also holds the device lock, so a later poweroff hangs in
> device_shutdown().
>
> Mark the connector as being unregistered before tearing down the
> partner and make ucsi_con_mutex_lock() treat that like a disconnect,
> so the altmode work bails out and cancel_work_sync() can complete.
>
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
>  drivers/usb/typec/ucsi/ucsi.h | 1 +
>  2 files changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index cf5d3d2fd17a..ccea4e8bfe47 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               WRITE_ONCE(con->unregistering, true);
>                 ucsi_unregister_partner(con);
>                 /*
>                  * queue delayed items immediately so they can execute
> @@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
>   * ucsi_con_mutex_lock - Acquire the connector mutex
>   * @con: The connector interface to lock
>   *
> - * Returns true on success, false if the connector is disconnected
> + * Returns true on success, false if the connector is disconnected or
> + * being unregistered
>   */
>  bool ucsi_con_mutex_lock(struct ucsi_connector *con)
>  {
> @@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con=
)
>
>         while (connected && !mutex_locked) {
>                 mutex_locked =3D mutex_trylock(&con->lock) !=3D 0;
> -               connected =3D UCSI_CONSTAT(con, CONNECTED);
> +               connected =3D UCSI_CONSTAT(con, CONNECTED) &&
> +                           !READ_ONCE(con->unregistering);

Hi Chia-Lin,

Thank you for the fix.
We already have "is connected" flag =E2=80=94 UCSI_CONSTAT_CONNECTED.
No new "is connector" variable is needed.
Could you try clearing this flag within ucsi_unregister_port() function?

Thanks,
Andrei
