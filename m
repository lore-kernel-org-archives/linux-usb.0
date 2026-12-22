Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910484;
	b=uy10x5tvj0KAFRjKU3JxxVHxzQf27UQYTsknzefoU3vYcAowU0J6PcXA12snZyBZJWTU
	 i9YnWsjKYbVqM/Jk4r17sg3iWaOBUQ+psHQZ/bRV/OkI9+Tj7/fToBqc68C+HmXU3erly
	 uZs/hLPfP8q8l2dA7SwP8MrnNVGOyo+2TYZiUbuVmmXy2LeXNJqV3T6HR8tF7YmCLMUPm
	 rtYmRdKE5A0nGx0nSNGskfLiqGEi3wI+ukIUmkZj2d46bxytKARBhbt+CbJ/xugx32IOC
	 Oyl2S5CIZqR1SEBvfU6oB827hyFmSgvxamEW2o7jFtnO1XLoEC9KWYQdBQptuKJhbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8fnY77Rx8b6uj5HQvVQqlUH6Ppl8DDnpwMIP9lTaEs=;
	b=kWRxd0FJ2FLTTGC9d+x7bhbSl5OroZJGgfCY8ZjvW4Jsf/M8n4Hf9SPc9Fmou79KT2AT
	 64MZIFNWuxZjqDzAGXCajWgUXPTA9Es2tQfFMtmj2VSzE9lKKIQ/WJ71AxrvIFC00QAor
	 4wdguY5b0ortB/P3gwZALuqEVh2ePa5kp8WC6wcYUvUmMZsGRoAQWnDooJVGGPyxqdXwN
	 C85VF5/EJCpoR/MefOv57xWpW3IEgGWXjXlvkioRwjrsTFU31RWV87Srb4iD2tE5551KJ
	 MIi3VhC6AVhAIPxeYTBZvYax/nVH2Zhmjae+J18Fq/QiQJTxbsKh4fr/1Mzrp3ijQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFuwCOUn;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF027606A337
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF027606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFuwCOUn
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56076c6532dso4350831cf.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910483; x=1798515283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8fnY77Rx8b6uj5HQvVQqlUH6Ppl8DDnpwMIP9lTaEs=;
        b=HFuwCOUn0mZl3rsdfY/D8IKurhH7ntSL7IuncjfdI+gq+f19grz75i/Ad8AXP0zegb
         pMu6DdifSyRWNZfgSIK1/5W7CtMtbUyI2vQDSrtewrhMudGiPLWbKYd5m8izPio7iCP6
         77XHd6jFO/22rnm2SoMzETOZaKrelMEDfVhBDGupnmURhYwIwwpfo4L/L7GRwH3pC8CW
         fpr3KgoMBbZ5giCXPb328ZaDg+4Ed8nTkauvE2l7RkHyZyWVzY5/wVCckuxSZW7JqsgM
         aggD7OVADVu5Fsxl1RAI1yHUI/WVS5fFde5qOBQ3NlBsjK06WMJz+1TDxFmI0Qsq/0ZS
         RbWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910483; x=1798515283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8fnY77Rx8b6uj5HQvVQqlUH6Ppl8DDnpwMIP9lTaEs=;
        b=acvrRMOSmkcqVcAjYIqzs1KTfWVIRkylAnPqRdDghVxRaaNwOiZ4kbuiRTth73t0W4
         r7XOYBjCXgwSeAxPbNGTp+9RogQMuO33eaxN9Gc6Hn52tlcxxpvY7PBdBx0IdOpl8HKf
         YXUExvf2CzM3WnC9CC/dEYEhRmRi5BDs41eWtgf//jYYN9vkTP6bIK1+n6eXxe7KuDHe
         Ux8oURt971eE3faqIebTWTNH2y4aNN7MqycPGj0+pMWhEmV4Du6XiBFYtU1WHHWLc3/7
         O7ftyO4bDFWm8pG2eA8LS9MmTvyW7BGK41/Qo7i0f6BCntp4G5JWgif+n1RA2y2ABlh9
         kPPA==
X-Forwarded-Encrypted: i=1; AL+hErHTuudey20PDy1xpvHxvv6WwXCAoNd9PkSegAm/q7zh+anXj4+kSjcQfQQy5GXgiedW9q9FG7Blh0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4DueIee0jLL5R2lfZT/X1xG3AY1RZrpA5ziP3B+FTaVLymMHR
	Gx77qMyj7k4TCEvrP71FptHm0EapnhSWPpkzB7CHj01e6VNo5ZLR3AjG
X-Gm-Gg: AZFdTZdSCvSmRjtvA6MiP4R3FNU6YOWB0YK7GdELWRJ+VKkE1PTSHZR/0x5lpBD34C+
	MP5nCCjE7maRWMPOOZZYYAQim2foTD+ZDXPj27ksmsV5ReHWRaezqFZCGOPC/n4lKKBxF32J5NA
	B3t2Do8Ph6wO8MCHcmNJo1cp2XJpcYTz+B4rTireq+aLeEsANMTDIwomq86YmNMldMCOwIlGC8L
	t4o5GE2gJzdttNylnKC+rPPYBtoEICsotViCT5sP369R7GLqfemNiEhpg8cPaGVayENmicqLUy1
	z/GywVl39726wb0p7Zkv8qUEqronWEmuenzFkWKDksrmijbEWtUAIxHik/1L0ClV3VETsDR1zGk
	JhvVM69izAwocf7dgF85XsgTKe1Qw74zCseR3cvewA7g//EvGDKfndjHkYocQsd9C1cbkC6ibs4
	0il6/WQM/UaDX7M55eSO6VeKqy7oDAgU9osmSNZrvPa7fWpdh+SVmG7d8ZbyZoYcp9+oLB5muZL
	p5gjEfmy4ylLByU7pKsJGvOv3U7OfcSU60GJuggveQYfnYE1OLFb4L0JGqLapY8FGOF1HFqP2vp
	Wzig1oxcp0p3QsdCHr6dvMzItHLiqfDlmWcJ9oiXO8ByeVs42vwVZrtd5fQsupIeqlnb9g==
X-Received: by 2002:ac8:5708:0:b0:560:1f8e:14f9 with SMTP id d75a77b69052e-5608f50e5e6mr16920361cf.44.1797910482810;
        Mon, 21 Dec 2026 19:34:42 -0800 (PST)
Received: from AI-Testing.lan ([2603:7080:95f0:92e0:255c:9a1b:e898:fab0])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5608e253e1dsm10919541cf.5.2026.12.21.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:34:42 -0800 (PST)
From: Mackenzie Summers <summers.mackenzie@gmail.com>
To: gregkh@linuxfoundation.org
Cc: stern@rowland.harvard.edu,
	linux-usb@vger.kernel.org,
	Mackenzie Summers <summers.mackenzie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: usbtmc: Limit uninterruptible waits in the write path
Date: Mon, 21 Dec 2026 21:32:36 -0600
Message-ID: <20261222033236.460442-1-summers.mackenzie@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

usbtmc_generic_write() uses the timeout set with USBTMC_IOCTL_SET_TIMEOUT
for down_timeout() on limit_write_sem and for
usb_wait_anchor_empty_timeout().  Both waits are uninterruptible, both
are done with io_mutex held, and the ioctl accepts any value from 100 ms
up to U32_MAX.

If the device stops completing bulk-OUT transfers, a writer that set a
long timeout sleeps unkillably for up to 49 days.  Every open, write,
ioctl and close of the same device then blocks unkillably on io_mutex.
The blocked opens hold minor_rwsem, which stalls usb_register_dev() for
other drivers as well.  syzkaller reports this as "INFO: task hung in
usbtmc_generic_write", "... in usbtmc_flush" and "... in
usb_register_dev".

Commit 7784caa413a8 ("USB: usbtmc: Use usb_bulk_msg_killable() with
user-specified timeouts") made the usb_bulk_msg() callers killable but
left these two waits alone.

Limit the timeout used for them to 60 seconds.  The timeout stored by
the ioctl is unchanged, so reads, which are killable, still honor longer
values.  A synchronous write that makes no progress now fails with
-ETIMEDOUT after at most 60 seconds.

Found with syzkaller. This patch was prepared with the help of an AI
coding assistant (Claude).

Fixes: 048c6d88a021 ("usb: usbtmc: Add ioctls to set/get usb timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Mackenzie Summers <summers.mackenzie@gmail.com>

---
Tested on next-20261218 (usbtmc.c is identical in v7.4) with KASAN, in
qemu with raw-gadget + dummy_hcd, running the syzkaller reproducer with
syz-execprog -repeat=0 -procs=4 and hung_task_panic=1 (140 s timeout):

 - unpatched: hung-task panic after about 3 minutes, writer in
   usb_wait_anchor_empty_timeout() under io_mutex.
 - patched: no hung task in a 7 minute and a 25 minute run.  Stalled
   writes returned -ETIMEDOUT after 60 s (6 times in total).

The limit bounds each writer, not the total time a task can wait on
io_mutex: several writers queued behind each other on one stalled device
could still add up to more than the hung task timeout.  I saw three
queued back to back (about 120 s for the last one) but no report.
Making these waits killable would address that and could be done on
top.

The lock holder on the unpatched kernel:

INFO: task syz.0.3103:57757 blocked for more than 143 seconds.
      Not tainted 7.4.0-rc7-next-20261218 #1
task:syz.0.3103      state:D stack:29064 pid:57757 tgid:57724 ppid:45690
Call Trace:
 <TASK>
 schedule+0xd9/0x2c0 kernel/sched/core.c:7598
 schedule_timeout+0x128/0x2a0 kernel/time/sleep_timeout.c:99
 usb_wait_anchor_empty_timeout+0x257/0x3f0 drivers/usb/core/urb.c:963
 usbtmc_generic_write+0x94f/0xb50 drivers/usb/class/usbtmc.c:1243
 usbtmc_write+0x8a1/0xcd0 drivers/usb/class/usbtmc.c:1640
 vfs_write+0x2b7/0xfc0 fs/read_write.c:670
 ksys_write+0x12a/0x250 fs/read_write.c:724
 do_syscall_64+0x116/0x750 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

locks held by syz.0.3103/57757: 1, last CPU#1:
 #0: ffff88802233ccc8 (&data->io_mutex){+.+.}-{4:4}, at: usbtmc_write+0xc3/0xcd0 drivers/usb/class/usbtmc.c:1542
locks held by syz.1.3097/57750: 1, last CPU#1:
 #0: ffff88802233ccc8 (&data->io_mutex){+.+.}-{4:4}, at: usbtmc_flush+0xb3/0x2b0 drivers/usb/class/usbtmc.c:227
locks held by syz.4.3105/59473: 2, last CPU#1:
 #0: ffffffff8a9c24a8 (minor_rwsem){++++}-{4:4}, at: usb_open+0x25/0x230 drivers/usb/core/file.c:38
 #1: ffff88802233ccc8 (&data->io_mutex){+.+.}-{4:4}, at: usbtmc_open+0x475/0x8f0 drivers/usb/class/usbtmc.c:188

syzkaller reproducer (no C reproducer; it needs the raw-gadget side).
The calls that matter are the connect, the first open, SET_TIMEOUT with
0xfffffff9 and the final write; the rest is minimization residue:

r0 = syz_usb_connect(0x0, 0x39, &(0x7f0000000000)=ANY=[@ANYBLOB="1201000200000040570907040000000000010902270001010080fa0904000003fe0301000705010200020007058202000200"], 0x0)
syz_usb_control_io(r0, 0x0, 0x0)
r1 = syz_open_dev$usbtmc(&(0x7f0000000040), 0x0, 0x2)
ioctl$USBTMC_IOCTL_SET_TIMEOUT(r1, 0x40045b0a, &(0x7f0000000080)=0xfffffff9)
r2 = syz_open_dev$usbtmc(0x0, 0x0, 0x2)
ioctl$USBTMC_IOCTL_GET_TIMEOUT(r2, 0x80045b09, 0x0)
syz_usb_connect$hid(0x5, 0x0, 0x0, 0x0)
syz_usb_control_io(0xffffffffffffffff, 0x0, &(0x7f0000000cc0)={0x84, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0})
syz_usb_control_io(0xffffffffffffffff, 0x0, 0x0)
ioctl$USBTMC_IOCTL_CTRL_REQUEST(0xffffffffffffffff, 0xc0105b08, 0x0)
write$usbtmc(r1, &(0x7f0000000b40)="0f22936ca997f4faa4b3c406c094b73a1d2f3a9e1d4a3d2de21b8cf57e75956b41562fca8b691c10b44f339d82ce96ac95801e4404738c51e2c473975f400d549c37d7f77dd2b2bdd6a286b5e560fc683568c06a82c45fdde4b8bff34d3acc5eefb12a91daf2bb43dfbde21f7781ea2835281da23b22106f010f4a6a50297057fa010a9ac8", 0x85)

I can provide the kernel config and full console logs.

 drivers/usb/class/usbtmc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/class/usbtmc.c b/drivers/usb/class/usbtmc.c
index 51cd932..a00544f 100644
--- a/drivers/usb/class/usbtmc.c
+++ b/drivers/usb/class/usbtmc.c
@@ -34,6 +34,8 @@
 #define USBTMC_MIN_TIMEOUT	100
 /* Default USB timeout (in milliseconds) */
 #define USBTMC_TIMEOUT		5000
+/* Maximum time (in milliseconds) a write may wait uninterruptibly */
+#define USBTMC_MAX_WRITE_TIMEOUT	60000
 
 /* Max number of urbs used in write transfers */
 #define MAX_URBS_IN_FLIGHT	16
@@ -1157,7 +1159,11 @@ static ssize_t usbtmc_generic_write(struct usbtmc_file_data *file_data,
 	if (remaining > INT_MAX)
 		remaining = INT_MAX;
 
-	timeout = file_data->timeout;
+	/*
+	 * The waits below are uninterruptible and callers hold io_mutex, so
+	 * do not let a user-specified timeout stall them for too long.
+	 */
+	timeout = min(file_data->timeout, USBTMC_MAX_WRITE_TIMEOUT);
 	expire = msecs_to_jiffies(timeout);
 
 	while (remaining > 0) {
