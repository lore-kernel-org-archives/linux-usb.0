Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027462;
	b=zwEowqnPt7oMmOb9zgbrmqI+BkobhOLCbZQ2BR/vQqvCv3KQxpwHW3nwBmtm5rKvpxay
	 Bf2apzRWw3OwKEJO6wEInGyg+ZjZEjASl+aTFb7tbRHQnJvTekSm7S7g9kp6QjlxZD0Do
	 NcCEJGA9QGsdGaZJQprypAJYR6uPrNJ7o41LX6JayhSe+ysxWoWuIu+7V7Y5iWUcTw1CZ
	 h8pmwv3IlXDMpnVO+5jf4TCd6kAf/CrLkWStDiV7ZR+7ofj/n/pulg1tOkaOGQ3czmQi+
	 DA2IO9kceAide6Iwrla8h6K/8JaOny8T2W88cGAqgIhdSXXgVhlNQm6Tu8zZYvXW7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0NWoxTColc/Hd6gGAyQOrHqkPXWCmLBKKTmRuOy05Rs=;
	b=BQUjQjZceDvLxuyvO222DjptfG8dqTmTklRJAXbEEUHapgC1OSyEty6sm2lZvjxzx8GV
	 H2B7ENj3u6HZgAJ4tuYvNixPD2ZR/3MlQXpqfPdAmVpVYXRC4HqU/17cTG4rF4RQBKiDv
	 cFvPyuECdaFZUhqKuWc0gvEATcDFbWN4+xuGf9ntmGNx5MemF1i0FujoZiLa4sKmTis1F
	 vyUj3TiY/rGo9ON9NwrmhxtuUyE8XNLjs6tYJ6QMUvLe88DuoFqj0dF+yJyDawdUvYHva
	 s2JHNT5LCvUDoq8h+kVOfyDZa+0B5Eg6fhljRnsLNIlzihYawkULP6uPYMtwuPWMfww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ76A9W1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D028F606A33C;
	Wed, 23 Dec 2026 12:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQ76A9W1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CFF1F000E7;
	Wed, 23 Dec 2026 12:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027462;
	bh=0NWoxTColc/Hd6gGAyQOrHqkPXWCmLBKKTmRuOy05Rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gQ76A9W1877gnfrTcZN0DrAe5UO41pTIoBsrGBVIbjUcLwp6+4JpIcT+eOBB54spE
	 KroG6VqKB1qgOqDpRtlUJDME9yz/wjDYWhNMzo31Fy9hTl0bKo2n67DubcgLHttqJv
	 ViPG6MpO4JBHueHN0/m/ULe0Lms70WZaVB5w+ytaiyaGr1NJLxeh/DYp7cn5Jwo6w/
	 3MMGGqO1gz0N5682WLO4kFG2xXiN5SlrFT2XwF5jfdvthNSCmNqPBGb3UatIK8sQzF
	 jitI3MMbdHF0G1qDp3Ajs+cWsiqEmCtVWyYqUSMOSPEDCmnWfp/UGXGwqMmlh+GcO7
	 hNbeM0WbeBBDw==
Message-ID: <sashiko-outbox-286044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: typec: ucsi: Do not run connector work during
 system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <5a0e4c2573230ff1a10f40e195d8f957bfc022ee.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
 <5a0e4c2573230ff1a10f40e195d8f957bfc022ee.1798025836.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:04:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: typec: ucsi: ucsi_suspend() drops connector work cancel
  on kexec/snapshot
- [Medium] usb: typec: ucsi: stale EVENT_PENDING across suspend drops
  post-resume events
- [Medium] usb: typec: ucsi: WQ_MEM_RECLAIM on con->wq triggers flush
  dependency warning
--

commit b824ea381d7d475d3c67a0cee11a31d78cdb2ecc
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

usb: typec: ucsi: Do not run connector work during system suspend

This commit moves UCSI connector work and per-connector partner task
workqueues onto freezable workqueues and removes the connector work
cancellation loop from ucsi_suspend().

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index a0fa769180a5a..50cc38d3bad8d 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1598,7 +1598,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 nu=
m)
>  	con =3D &ucsi->connector[num - 1];
> =20
>  	if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
> -		schedule_work(&con->work);
> +		queue_work(system_freezable_wq, &con->work);
>  }
>  EXPORT_SYMBOL_GPL(ucsi_connector_change);

[Severity: Medium]
Can leaving EVENT_PENDING set across suspend drop a post-resume connector
change event on another connector?

After freeze_workqueues_begin() freezes system_freezable_wq, notifications
can still arrive until the controller or EC stops during dpm_suspend().
Because ucsi_resume_work() runs on the non-freezable system_dfl_long_wq
during dpm_resume(), it re-enables PPM notifications before
thaw_workqueues() unfreezes system_freezable_wq:

PM / resume path                  Notification / kworker
freeze_workqueues_begin()
                                  ucsi_connector_change(ucsi, A)
                                    set_bit(EVENT_PENDING)
                                    queue_work(system_freezable_wq,
                                               &conA->work)
dpm_suspend()
  ucsi_suspend()  (keeps conA->work queued)
...
dpm_resume()
  ucsi_resume()
    ucsi_resume_work() (non-freezable)
      UCSI_SET_NOTIFICATION_ENABLE
                                  ucsi_connector_change(ucsi, B)
                                    EVENT_PENDING set  <-- dropped
thaw_workqueues()
                                  conA->work runs
                                    UCSI_ACK_CONNECTOR_CHANGE
                                      <-- clears PPM event for B

ucsi_resume_work() calls ucsi_partner_task(con, ucsi_check_connection, 1, 0=
),
which returns early when con->partner is NULL, and ucsi_check_connection()
returns early when an already-connected port stays connected.  When
conA->work runs after thaw, ucsi_acknowledge() sends the PPM-global
UCSI_ACK_CONNECTOR_CHANGE, clearing connector B's pending event without
processing it and leaving connector B out of sync.

Canceling con->work in ucsi_suspend() and clearing EVENT_PENDING when
cancel_work_sync() returns true would avoid this.

> @@ -1855,7 +1855,7 @@ static int ucsi_register_port(struct ucsi *ucsi, st=
ruct ucsi_connector *con)
>  	if (!name)
>  		return -ENOMEM;
> =20
> -	con->wq =3D create_singlethread_workqueue(name);
> +	con->wq =3D alloc_ordered_workqueue("%s", WQ_FREEZABLE | WQ_MEM_RECLAIM=
, name);
>  	kfree(name);
>  	if (!con->wq)
>  		return -ENOMEM;

[Severity: Medium]
Does keeping WQ_MEM_RECLAIM on con->wq without __WQ_LEGACY trigger
check_flush_dependency() warnings?

create_singlethread_workqueue() carried __WQ_LEGACY, which suppressed the
WQ_MEM_RECLAIM -> !WQ_MEM_RECLAIM warning in check_flush_dependency().
Dropping __WQ_LEGACY while keeping WQ_MEM_RECLAIM enables that WARN_ONCE
splat even though con->wq is not in the memory reclaim path.

On con->wq, ucsi_poll_worker() -> ucsi_check_connection() ->
ucsi_partner_change() calls usb_role_switch_set_role().  With drivers that
tear down the host controller synchronously (such as cdns3 via
cdns_role_set() -> cdns_host_exit() -> platform_device_unregister()),
hub_quiesce() flushes hub->post_resume_work on system_power_efficient_wq and
hub->tt.clear_work on system_wq, both of which lack WQ_MEM_RECLAIM.

Dropping WQ_MEM_RECLAIM from alloc_ordered_workqueue() avoids both the
warning and an unneeded rescuer kthread per connector.

> @@ -2250,21 +2250,14 @@ static void ucsi_resume_work(struct work_struct *=
work)
> =20
>  int ucsi_suspend(struct ucsi *ucsi)
>  {
> -	int i;
> -
>  	/*
>  	 * Cancel pending work so it cannot access the firmware after the ACPI
> -	 * EC is stopped for suspend; state is re-read on resume.
> +	 * EC is stopped for suspend; state is re-read on resume. The connector
> +	 * work is on a freezable workqueue.
>  	 */
>  	cancel_delayed_work_sync(&ucsi->work);
>  	cancel_delayed_work_sync(&ucsi->resume_work);
> =20
> -	if (!ucsi->connector)
> -		return 0;
> -
> -	for (i =3D 0; i < ucsi->cap.num_connectors; i++)
> -		cancel_work_sync(&ucsi->connector[i].work);
> -
>  	return 0;
>  }
>  EXPORT_SYMBOL_GPL(ucsi_suspend);

[Severity: Medium]
Does dropping cancel_work_sync() from ucsi_suspend() regress commit
7c4a234bd31a ("usb: typec: ucsi: cancel pending work on system suspend") on
kexec jump and /dev/snapshot restore?

Both kernel_kexec() and snapshot_ioctl() (SNAPSHOT_FREEZE followed by
hibernation_restore()) only call freeze_processes(), never
freeze_kernel_threads(), so system_freezable_wq and con->wq remain unfrozen
when dpm_suspend_start() runs.  Pending connector work can then execute
after the ACPI EC or I2C switch/mux controllers are stopped, causing failed
_DSM evaluations or I2C accesses.

Keeping the cancel_work_sync() loop in ucsi_suspend() and clearing
EVENT_PENDING when cancel_work_sync() returns true works whether the
workqueue is frozen or not.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025836.gi=
t.tvlad744@gmail.com?part=3D2
