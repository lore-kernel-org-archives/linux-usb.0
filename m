Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789191;
	b=pERlJrBaZBgCkiN79wcQKAEYptbbu4hrfcZwtDTfXkFSA3E52s5xuWj8cLnFIhvb+XN5
	 BGi5LIj4jFPEg5Quv2M0HZNNRBKdHuIAL65ur1lZshAxx/ib/EtobTxvJXICPpOFrBILS
	 ItzRpLhtZbQxDyYA+pDJX9P0gP98pc1/BBcAz+OJf2j12r2HXckV5yKy87ESGre5JrX83
	 dUrME4UHcHDO6pE9yvH2uGzbjHHNGlxK26iGwx4eiNJH5OahCIuujkJXgVf+pkWsn2gZg
	 p5QIFX4H9soUgtx0XXLLmUMNdbLHiYuLBgEOijUy88wG2Yd5O5aIhmj8ve/UzhbDAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/wYaUd6ejuKZQ05F8zJcEai6wnFsP6qni03M82jgfFw=;
	b=x3TIbxGQsHBT5c/IBYE07bHdRGJ3wm+4eQYd9qDBpKMYQ5+On/6+JLMl3Z6Wsi2dDOtF
	 aJfpffVNUO6PtrkifOPaYh4bAm3ncfshVeUfS4S6+nxmDzfBSpFmhf4REA3i1PvqQ0ucg
	 CL5gp8uwb/a/f+iO860+Lm46Egu50P2q65dCFPrOkUk06lYZ0O2ZsqjJKBfZVWtfav19G
	 3MthHJvgNdwiTevEJ/4hAAsm05zl9ivzO39ptCnmkYaY1SncnatcZXSqyNlEn1c4STX3E
	 QUDtixl17tnq1v6mF+Km1FSKVSPyRJ9rrKjeZTji/VDuHCI0KQWRFSgeXGY6gn1p7nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeLQkv0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B7606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 04:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeLQkv0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729601F00936;
	Wed,  9 Dec 2026 04:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789190;
	bh=/wYaUd6ejuKZQ05F8zJcEai6wnFsP6qni03M82jgfFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NeLQkv0f06y8htJll4WaEBF4zTmhlOTwAA9tIQKHKgA2AUUW/lzMNLTGlzT4lyE21
	 GGV+Q1nQQriwdO3ctXL9gfOcMV6HMey5vM6BAM600nPodTcTx6Wk35sUdaSE0N//Wa
	 s1FSue89WX814RH23H7jmb8UKGyhC/wE0paFqYK/lkPb6X0GJkEn8iS5mw+HqTmqIU
	 6pAO+wuym63cKu00AS/pCZi/jwAYjrnKZ0kSv9wz7MlP/LALijulc61rj5UMoIBDqg
	 l7qfBNa2gjfsbeKr5ZfQ2sOYSCxZJ9rI4jJTWrFUoLxTCbQGz1q4tE/YoDkbEGPv1t
	 Yemucs/B0qNfA==
Message-ID: <sashiko-outbox-258015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209035017.382050-1-acelan@gmail.com>
References: <20261209035017.382050-1-acelan@gmail.com>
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
Date: Wed, 09 Dec 2026 04:06:30 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: typec: ucsi: polled_cci check ignores UCSI_CCI_BUSY
- [High] usb: typec: ucsi: stale COMMAND_COMPLETE accepted as silent
  completion
- [Medium] usb: typec: ucsi: ignored poll_cci() error in
  ucsi_sync_control_common()
- [Medium] usb: typec: ucsi: poll_cci() in sync_control drops
  connector-change events
- [Medium] usb: typec: ucsi: ucsi_sync_control_common() ignores
  UCSI_CCI_BUSY in poll
- [Low] usb: typec: ucsi: wrong timeout in commit log and dead poll_cci
  NULL check
--

commit ef0f326aab2ccf9d26c9d87ea15558c26e22bbd9
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: recover from silent PPM completion in sync_control

This commit polls CCI once via poll_cci() when ucsi_sync_control_common()
times out waiting for a notification, and falls through to normal completion
handling if the expected CCI completion bit is already set.

> Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
> ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
> would wake ucsi_sync_control_common().  The driver then times out after
> 5 seconds and returns -ETIMEDOUT, even though the EC finished the command
> successfully.

[Severity: Low]
The commit message says the driver times out after 5 seconds, but
ucsi_sync_control_common() waits UCSI_TIMEOUT_MS, which is 10 seconds since
eb4573cf2fd8 ("usb: typec: ucsi: use UCSI_TIMEOUT_MS for sync command
completion").

The NULL check on ucsi->ops->poll_cci is also dead code: ucsi_create()
rejects any struct ucsi_operations without poll_cci since 976e7e9bdc77
("acpi: typec: ucsi: Introduce a ->poll_cci method"), and ucsi_reset_ppm()
already calls it unconditionally.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 78c3d81055229..cf5d3d2fd17af 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 co=
mmand, u32 *cci,
>  		goto out_clear_bit;
> =20
>  	if (!wait_for_completion_timeout(&ucsi->complete,
> -					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
> -		ret =3D -ETIMEDOUT;
> +					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
> +		u32 polled_cci =3D 0;
> +
> +		/*
> +		 * Notification from EC did not arrive.  Poll once to check
> +		 * whether the PPM actually finished without firing a notify.
> +		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
> +		 * correctly report -ETIMEDOUT below.
> +		 */
> +		if (ucsi->ops->poll_cci)
> +			ucsi->ops->poll_cci(ucsi, &polled_cci);

[Severity: Medium]
Can poll_cci() populate polled_cci before failing and returning an error?

In ucsi_itepd_poll_cci() -> itepd_process_event(), *cci is written before
reading ITEPD_UCSI_MSG_IN_REG and clearing ITEPD_VENDOR_WC_INT.  If either
I2C transfer fails, itepd_process_event() returns an error without updating
cached itepd->cci and itepd->msg_in while polled_cci holds the completion b=
it.

Because the return value of poll_cci() is ignored, ucsi_sync_control_common=
()
keeps ret as 0 and either reports false success for UCSI_ACK_CC_CI or retur=
ns
stale cached data.  Checking poll_cci()'s return value and treating an error
as a timeout avoids this.

[Severity: Medium]
Can calling poll_cci() here drop pending connector-change events?

struct ucsi_operations documents poll_cci() for polling while notifications
are disabled, whereas ucsi_sync_control_common() runs with notifications and
backend IRQs enabled.  That also forces ACPI _DSM reads that 976e7e9bdc77
("acpi: typec: ucsi: Introduce a ->poll_cci method") noted break some BIOSe=
s.

On ucsi_itepd, ucsi_itepd_poll_cci() can race with the IRQ thread and clear
the hardware interrupt latch without notifying the UCSI core:

CPU0                              CPU1
ucsi_sync_control_common()        itepd_irq_thread_fn()
  wait_for_completion_timeout()
  ucsi_itepd_poll_cci()
    itepd_process_event()
      lock(&itepd->event_lock)
      write ITEPD_VENDOR_WC_INT
      unlock(&itepd->event_lock)
                                    itepd_irq_process()
                                      itepd_process_event()
                                        raw =3D=3D 0 -> IRQ_NONE  <-- event=
 lost

ucsi_itepd_poll_cci() discards ITEPD_EVENT_UCSI instead of calling
ucsi_notify_common(), and ucsi_sync_control_common() never checks
UCSI_CCI_CONNECTOR(polled_cci).  Any pending connector-change event is then
permanently lost and UCSI_ACK_CONNECTOR_CHANGE is never sent.

> +
> +		/*
> +		 * If the relevant completion bit is not set, the EC has not
> +		 * completed the command; report the timeout.  Otherwise fall
> +		 * through to out_clear_bit, which reads CCI+data normally,
> +		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
> +		 */
> +		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
> +		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
> +			ret =3D -ETIMEDOUT;
> +	}

[Severity: High]
Can this mistake a stale UCSI_CCI_COMMAND_COMPLETE from an earlier
unacknowledged command for a silent completion of the current command?

Backends such as ucsi_itepd and ucsi_acpi do not clear CCI in async_control=
()
for normal commands.  If a previous command completed and its
ucsi_acknowledge() failed in ucsi_run_command(), UCSI_CCI_COMMAND_COMPLETE
remains latched (and ucsi_itepd_poll_cci() returns cached itepd->cci).

A later non-ACK command that genuinely times out, such as ucsi_read_error()
or the retry in ucsi_init(), then returns 0 with the previous command's sta=
le
CCI and MESSAGE_IN payload.  That also suppresses timeout recovery such as
cros_ucsi_sync_control() scheduling write_tmo.

[Severity: High]
Does this accept completion bits in polled_cci even when UCSI_CCI_BUSY is s=
et?

ucsi_notify_common() ignores CCI whenever UCSI_CCI_BUSY is set because some
firmware reports bogus completion bits alongside it (see 7fa6b25dfb43
("usb: typec: ucsi: Fix busy loop on ASUS VivoBooks")), which forces this
timeout path to run.

For a non-ACK command, accepting UCSI_CCI_BUSY | UCSI_CCI_COMMAND_COMPLETE
leaves ret as 0, reads bogus MESSAGE_IN bytes into the caller's buffer, and
populates *cci with UCSI_CCI_BUSY.  ucsi_run_command() then recurses on
UCSI_CANCEL without a limit, overflowing the stack if the PPM stays busy.

[Severity: Medium]
What happens to UCSI_ACK_CC_CI if polled_cci has both UCSI_CCI_BUSY and a
bogus UCSI_CCI_ACK_COMPLETE set?

ucsi_acknowledge() passes cci =3D=3D NULL to sync_control(), so out_clear_b=
it
skips read_cci() and returns 0 while the PPM is still busy.  That leaves the
command unacknowledged and desynchronizes the UCSI command state machine.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209035017.3820=
50-1-acelan@gmail.com?part=3D1
