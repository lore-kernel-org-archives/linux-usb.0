Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966114;
	b=nq10jHImzDIvIETnvvGL53dMfFCMOjlVP+ogoqXUp9eDKXrnRt+Z2nhfCsYcnzsGAZXh
	 vZkslEUjwxb0DTAss7fa2auIvj0cvYzPmUvtglqT3YBz5KYSaAATm5o+b7lGHcGwi4Ww4
	 GsEIgOvRw15gL7wiVO/CCyKHGN/urygFgtdk45jeQlcZmQGv7c0/Juy44oQlM5gmyUyHK
	 TDLcTv+tyOF7RUogKrr/gQsZTw3My2SEZ1GS9+6gE3HCI7VUJeJyTpOz6QxY2TzsVX9x3
	 J6zZGjUwT2Ux2O9wc9k0DF6bNg89UnVg96oxYWAjxHSNtidOCncP/kmq4N8Bgxfbjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966114;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=UptMRu1RmWWGPQetxrsG7WzvG1lhugSwidBghD9wZmw=;
	b=ZwXs2YMACI4hzzV8D/qsIckjA5/zyX1KHNeCRNZh9U1A0ig6YAlKdtJD7lem89hyQHbC
	 Cts6F41Izx+U6uXBHQ7UmZZ0/2xOZ+q80vJmSmAy75XPDtCbwQJXexfpoyngssujaFY0t
	 2DaEOvL0Jyw5tTNrhBbev0avT4xGZUETmy+cBLEx/GyRZgVnvmNU2BlEBwAjCocsqEuUJ
	 wQMNOws6gNEG0vUaiwcCPxZy8/wxofr60I/5/miDcb0CMLdTxmzept8PrSEwjRBW/tUT+
	 SX21RonJaqvoibBdUhPx5iVLtdotMT8gRThIYC3dcQKSw+eiT0Z9Jy9jPJMGK9cCi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njTX6rA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAE0606A327
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 15:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njTX6rA6
Received: by smtp.kernel.org (Postfix) with ESMTPS id 345D11F0089B
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 15:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795966114;
	bh=UptMRu1RmWWGPQetxrsG7WzvG1lhugSwidBghD9wZmw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=njTX6rA6zuxUKlrQO4k1h+puvssmscjXPk6pVTZdHPSKJreC+649wCuuaLn4xQvtC
	 APVN+tN6RMlKTCxIgHIr3lOk0mKifH0JxM3x/aQeDgM6jY/Vj2gvi3KWbSRmAU200h
	 zVcAx2jNFvSgd4B3rzITfnPI3iRaC1WCI53VUmCGdPgURkpK7Tv07ENqiBnqMiD5qi
	 Xxt/kAcBOUqUZLX23dY8WElblJt0nBaKR+1RFQFQKGb0pQOQo3YIMQctgHOAbCTkLZ
	 hexiIA5KS4QeAVUgDQKVylc/x4nHMakQLfkZb1EQmffFiqQNbM6/FARu/eRsg3vPHI
	 vULhiVPm4Fkig==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 28A56240040F; Sun, 29 Nov 2026 15:28:34 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222298] hid-steelseries-arctis kernel module not working for
 SteelSeries Arctis 7 1038:12ad
Date: Sun, 29 Nov 2026 15:28:33 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: im@averystrange.place
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222298-208809-rxHq2phpx9@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222298-208809@https.bugzilla.kernel.org/>
References: <bug-222298-208809@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222298

im@averystrange.place changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |im@averystrange.place

--- Comment #3 from im@averystrange.place ---
It looks like this is specific to the Arctis 7, and is due to commit 7e749a=
7.=20
A message on the LKML has a potential fix -- I am running 7.3.6 with this p=
atch
and can confirm it fixes all issues I was seeing on the Arctis 7.  Essentia=
lly,
the driver is sending the connection message and the battery status message
without a delay between them, and the receiver can't cope.  Combined with
another bug that tries to report battery status even when the headset isn't=
 on,
the new driver simply doesn't work for this exact model.=20=20


The aforementioned patch by Martin Oberleiter is found in the following LKML
post: https://lkml.iu.edu/2610.3/13307.html=20

Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
Signed-off-by: Martin Oberleiter <martin.oberleiter@xxxxxxxxx>
---
drivers/hid/hid-steelseries-arctis.c | 32 ++++++++++++++++++++++++++++++++
1 file changed, 32 insertions(+)

diff --git a/drivers/hid/hid-steelseries-arctis.c
b/drivers/hid/hid-steelseries-arctis.c
index df61fa33d..7b83ff8a3 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -6,6 +6,7 @@
* Copyright (c) 2026 Sriman Achanta
*/

+#include <linux/completion.h>
#include <linux/device.h>
#include <linux/hid.h>
#include <linux/kref.h>
@@ -47,6 +48,7 @@ struct steelseries_device {
bool battery_charging;

spinlock_t lock;
+ struct completion connection_reply;
bool removed;
};

@@ -101,16 +103,44 @@ static int steelseries_arctis_1_request_status(struct
hid_device *hdev)
return steelseries_send_output_report(hdev, data, sizeof(data));
}

+#define STEELSERIES_ARCTIS_7_REPLY_TIMEOUT_MS 100
+
static int steelseries_arctis_7_2018_request_status(struct hid_device *hdev)
{
+ struct steelseries_device *sd =3D hid_get_drvdata(hdev);
const u8 connection[] =3D { 0x06, 0x14 };
const u8 battery[] =3D { 0x06, 0x18 };
+ unsigned long flags;
+ bool connected;
int ret;

+ reinit_completion(&sd->connection_reply);
+
ret =3D steelseries_send_output_report(hdev, connection, sizeof(connection)=
);
if (ret)
return ret;

+ /*
+ * A request that reaches the transmitter before it has answered the
+ * previous one is answered with that stale reply relabeled with the
+ * new command byte, so a "connected" (0x03) reply to 0x14 would read
+ * as 3% battery. With the headset off, the battery reply is 0. Only
+ * ask for the battery once the connection reply is in and says the
+ * headset is connected.
+ */
+ if (!wait_for_completion_timeout(&sd->connection_reply,
+ msecs_to_jiffies(STEELSERIES_ARCTIS_7_REPLY_TIMEOUT_MS))) {
+ hid_dbg(hdev, "No connection status reply, skipping battery request\n");
+ return -ETIMEDOUT;
+ }
+
+ spin_lock_irqsave(&sd->lock, flags);
+ connected =3D sd->headset_connected;
+ spin_unlock_irqrestore(&sd->lock, flags);
+
+ if (!connected)
+ return 0;
+
return steelseries_send_output_report(hdev, battery, sizeof(battery));
}

@@ -175,6 +205,7 @@ static void steelseries_arctis_7_2018_parse_status(stru=
ct
steelseries_device *sd
case 0x14:
/* 0x03 means that the headset is connected to the transmitter. */
sd->headset_connected =3D data[2] =3D=3D 0x03;
+ complete(&sd->connection_reply);
break;
case 0x18:
if (!sd->headset_connected)
@@ -518,6 +549,7 @@ static int steelseries_arctis_probe(struct hid_device
*hdev,
sd->hdev =3D hdev;
sd->info =3D info;
spin_lock_init(&sd->lock);
+ init_completion(&sd->connection_reply);
INIT_DELAYED_WORK(&sd->status_work, steelseries_status_timer_work_handler);

ret =3D hid_hw_start(hdev, HID_CONNECT_DEFAULT);

---
base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
change-id: 20261029-arctis7-battery-1322f43fedce(In reply to tux_0xc0de from
comment #2)
> Hi,
>=20
> The Headset has been in use for 4 years now without any USB problems.
>=20
> The problem started 1-1=C2=BD month ago and looking at the kernel driver =
tree it
> looks like the hid_steelseries_arctis kernel module it was introduced as a
> self contained driver not long ago matching the time when my headset star=
ted
> to have problems. Further, removing the LKM the problem goes away and the
> USB driver stays in the kernel as an active driver.
>=20
> Thus, connecting the dots it looks like the introduction of
> hid_steelseries_arctis driver module also introduced the problem maintain=
ing
> the hid_steelseries_arctis active in the kernel.
>=20
> /m
>=20
>=20
>=20
> Afsendt med Proton Mail sikker e-mail.
>=20
> fredag den 20. november 2026 kl. 11:38, skrev bugzilla-daemon@kernel.org
> <bugzilla-daemon@kernel.org>:
>=20
> > https://bugzilla.kernel.org/show_bug.cgi?id=3D222298
> >=20
> > Micha=C5=82 Pecio (michal.pecio@gmail.com) changed:
> >=20
> >            What    |Removed                     |Added
> >
> -------------------------------------------------------------------------=
---
> >                  CC|                            |michal.pecio@gmail.com
> >=20
> > --- Comment #1 from Micha=C5=82 Pecio (michal.pecio@gmail.com) ---
> > (In reply to tux_0xc0de from comment #0)
> > > The problem is gone if not using LKM: hid_steelseries_arctis
> > >
> > > The problem has bee around for a while now (1-2 months) and is curren=
tly
> > > present in Arch Linux kernel version:
> > >
> > > ArchLinuxDesktopPC 7.3.4-arch1-2 #1 SMP PREEMPT_DYNAMIC Thu, 12 Nov 2=
026
> > > 20:11:37 +0000 x86_64 GNU/Linux
> >=20
> > Did it work in earlier kernels or is this new HW you got 2 months ago?
> > If it worked, did the offending driver exist in earlier kernels?
> >=20
> > --
> > You are receiving this mail because:
> > You are on the CC list for the bug.
> > You reported the bug.

It looks like this is specific to the Arctis 7, and is due to commit 7e749a=
7.=20
A message on the LKML has a potential fix -- I am running 7.3.6 with this p=
atch
and can confirm it fixes all issues I was seeing on the Arctis 7.  Essentia=
lly,
the driver is sending the connection message and the battery status message
without a delay between them, and the receiver can't cope.  Combined with
another bug that tries to report battery status even when the headset isn't=
 on,
the new driver simply doesn't work for this exact model.=20=20


The aforementioned patch by Martin Oberleiter is found in the following LKML
post: https://lkml.iu.edu/2610.3/13307.html -- I can pull the patch file I
created from the post (that I successfully applied to the 7.3.6 tree and ha=
ve
tested with positive results) if it helps.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
