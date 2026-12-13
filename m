Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194756;
	b=w+SknBRAIM/98ZQfLYwK4uEiQzWbolULbKwcUmz9MO4lc1AD3iLYmWQ6WetQvx8fvUZm
	 i9cIIlkQXMMwenVrhc1x9etlJNt6qTeRqD3ZLNpqx3aDXqM0IgYxUEHRe4TUG8XK/fkKN
	 Q3BzsIIH3VvQQcDOW/ytPWsskBx1sMrsuom+0mFNaS9X/6aYPNHai7WEkmxecR7fMgBFE
	 +EFRH1pn2v2bDQVHvm/Cv4nYrS3I8aXJbud5gb/6R9SmAKDauoJWZaJfFL9hhzVu2kWzr
	 zMA/qK2dpylx/ld0gYsswjAnh/67SKiD8l7LNx2IvcahIvSSG397dY2TUlqJAc0t6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4BNRMK1g8aY1NcgLmRo+ADMuRQM6tTgTYBc91c8xv6I=;
	b=PYEYwNt1XS2Zg7Pegwiizjw13KZOEBHJVema2Z2YWevYKp70cV4V4Qrmeap+3ixboQn8
	 1uyh9klX/K7X1luUIVX1RkPz+FhIYAIq6GwiXvU4QHxk6/aKaGj9B/lwiyNK6T+6846IH
	 15Y5cXdhGdhbYCeOksJmvObfI/ZAdzPaXBvIIac5mto9/HHh3j3GbiIfWoDC0AgyNocli
	 UhzDmsn0aW5zGROe7P6DdU2nPUmEjVUCTOBNLJ6N5se7H0v/5eqvxjsaaYiP5kuHnGtCH
	 qEx04y4GFEltjEFbx+UbSsbAZNi1apC4/zBDP6ZH1ihsqXLLY213q55oIcZh6YWNRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLeTSxWF;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898FB606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 20:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLeTSxWF
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso21482541cf.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797194754; x=1797799554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4BNRMK1g8aY1NcgLmRo+ADMuRQM6tTgTYBc91c8xv6I=;
        b=vLeTSxWFSV1hpww9CB2l01uWPB6S1VG/noJgK5ZXWtn0ihc9/l4z/NMMwWyizzVKkq
         v2gqFrV9SmKy7z/pjhr46lvsCKTQwxwbehVaau3aoJ1lCmZwPVncSg+tL12MzTedJ48K
         h9IWw7zNkEpFBh0j8c8rxypxC8shdZ3s4oba+EoLdQl0TmJLOQxtbh1SYXgCBWaCViNd
         rD/K0u4Y4UWw4gbeBY2E7iIeNo9gZfiXB8hQzne5ulE/EY5NEdX704rN/ZKdr8KJ3K5z
         MinyvALCJ3rYVBCKbu8tjnff2R+ZNVuAIDvJ5fb5lyB6SSX0nyirEigWZXMIJnKh5Uwk
         96zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194754; x=1797799554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BNRMK1g8aY1NcgLmRo+ADMuRQM6tTgTYBc91c8xv6I=;
        b=f6anpZY8Apl+nNmPUFsc82uh+v2PqHxk/i/h3D7Lb9Sdc8R1oK3tpkw0gOS91Ti4QF
         IlNlYJiIjp3oPN2IpaDLDseAzggGI2FE2lTZgeQSSrE8xh21YzGua4rrkCGHfLAK84pg
         5nt77UU8cXetgxTPjjQu1gItM7P6chsr503HD5vKkzydK+ceVWWiLdxyps4v3xsGX7CY
         W8Tk9bF8RrYRNzlk5+wx41g6856G7GgHWyizvZ4lU6N2q7QGeVp0MsrgAF1wKUbODnpo
         TtkyHQUt7S0BwppITxOeTsJA+xXt0xcAVj0s/BJ24dONCwz8r1Du7504yfzIGP1u4Z4x
         MBmg==
X-Forwarded-Encrypted: i=1; AL+hErGl/xIQ2WT8DEscMv3K+MSba2Mfe0+bowf+CDziUmt+Pq68Gzinx5FhuMveX82DD8dgRD6uoWKw2fQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EZMr/+yEOfnAqHzgmIojKqP959/pZDNI7PNY0V9bpCPuqagNq
	YA3FvgcpoIns/2W42QbzrMY+CLDKtryzKLVMzD7MZQbkRVznhxKxS9Ef
X-Gm-Gg: AZFdTZdcYWapv7DIEsFG9lY3jsP2SygWUsb923B9kZcpCJeLXec0azZqBw4QYIbpebG
	8o1/OMeyvICaUesdMEQ/a+mF+Z38da2yoGcPFnQqJE/SPZDpaJ3xcQEgKMKbiWw2PPZ+OxfdymH
	RSFRVuwSEEMQmUqCxWFzFRU4823mhGswi318UQGK7N5LG3vb2ensf3G7Au/0rE9Ua7r6W2z/NFT
	Jdw9WcrevX/GpJleKXUiz60h6YOWOROfX9OHGnHu21GvFTPrqV34BiDgHP/tPURrucsSuBkygFw
	ajBvyeLkGZrZ9zBJWMj2RzRTfhqM5uVomx6nZbrL8DEJ5ia4owBl8ENEExFvb7lA+Ntc0SSCJtU
	tSN32OFWLpBTbxGy7a/daZ4ZkTCh8+TEJpoVsHE0pWIZciEJ8Em2Pf/0zfqVj+32enaqaEwiVDU
	tvqcyRdFDY1PADxg0bu9+VT8Yf1GAeL8JwCEgt7kEBD2vmMSKgf32TOISAhf78Hg8niRjBUdn0/
	ETBFCz/OACP718chtiFjbQ+6av5UHuEHQWHl34BWmWv8laRhtHhW6xywyJWer/R/ZXPaODLxCpj
	Z68NQV3tNdGxi/MLvSB3zUCXEXvwOPODPcqcnkEUsnjgA0tn/yRbAFo=
X-Received: by 2002:a05:622a:120c:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-55ea9dc5eaemr95176991cf.16.1797194754486;
        Sun, 13 Dec 2026 12:45:54 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd875fesm23739871cf.26.2026.12.13.12.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 12:45:53 -0800 (PST)
From: Ruibo Lu <dingiso.kernel@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-usb@vger.kernel.org
Subject: [BUG] usb: gadget: f_tcm: use-after-free in uasp_status_data_cmpl() when the nexus is dropped
Date: Sun, 13 Dec 2026 15:45:47 -0500
Message-ID: <20261213204547.2723257-1-dingiso.kernel@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Kernel Maintainers,

I hit the following report while testing current upstream kernel:

KASAN: use-after-free in uasp_status_data_cmpl

on commit: 368c8aaaef5e (2026-12-12)

Root cause: in the UASP_QUEUE_COMMAND case of uasp_status_data_cmpl(),
the command cmd is freed by transport_generic_free_cmd() (f_tcm.c:733),
and just after that cmd->req is used by usb_ep_queue() (f_tcm.c:736).
cmd lives in the session's sess_cmd_map. If the nexus is dropped in
between, tcm_usbg_drop_nexus() -> transport_free_session() frees
sess_cmd_map, and the cmd->req read is a use-after-free.

We found one similar fix, c39d0916da47 ("usb: gadget: f_tcm: keep port
count until LUN teardown completes"), but it does not cover this: the
command has already dropped its LUN reference at this point, so the LUN
unlink does not wait for it, tpg_port_count drops to 0 and the nexus can
be removed.

This is a different path from the UDC-disconnect report [1], though both
come from f_tcm not waiting for in-flight commands.

Proposed fix (not yet a formal patch; happy to send a proper one if this
looks right): take the request before the command is freed, as
9c655fa88d29 ("usb: gadget: f_tcm: put the overlapped command's request
back on ep_cmd") does in usbg_cmd_work(). With it, the reproducer runs
clean, even though sess_cmd_map is still freed inside the window. This would
be

Fixes: a570559a4f27 ("usb: gadget: f_tcm: Allocate matching number of commands to streams")

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..944c2bf 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -671,6 +671,7 @@ static void uasp_status_data_cmpl(struct usb_ep *ep, struct usb_request *req)
 	struct usbg_cmd *cmd = req->context;
 	struct f_uas *fu = cmd->fu;
 	struct uas_stream *stream = &fu->stream[cmd->se_cmd.map_tag];
+	struct usb_request *cmd_req;
 	int ret;
 
 	if (req->status == -ESHUTDOWN)
@@ -716,6 +717,12 @@ static void uasp_status_data_cmpl(struct usb_ep *ep, struct usb_request *req)
 
 		hash_del(&stream->node);
 
+		/*
+		 * Take the request before the command is freed; the command can
+		 * be gone (or its slot reused) once it is released.
+		 */
+		cmd_req = cmd->req;
+
 		/*
 		 * If no command submitted to target core here, just free the
 		 * bitmap index. This is for the cases where f_tcm handles
@@ -733,7 +740,7 @@ static void uasp_status_data_cmpl(struct usb_ep *ep, struct usb_request *req)
 			transport_generic_free_cmd(&cmd->se_cmd, 0);
 		}
 
-		usb_ep_queue(fu->ep_cmd, cmd->req, GFP_ATOMIC);
+		usb_ep_queue(fu->ep_cmd, cmd_req, GFP_ATOMIC);
 		complete(&stream->cmd_completion);
 		break;
 

The reproducer, delay patch and .config are here.
https://gist.github.com/dingiso/f2ac161281289eed477b71ba09a85e1a

[1] https://lore.kernel.org/all/20261020052629.92551-1-yuz08559@gmail.com/

I'm happy to test debug patches or provide additional information.

BUG: KASAN: use-after-free in uasp_status_data_cmpl (drivers/usb/gadget/function/f_tcm.c:737)
Read of size 8 at addr ff1100011e85be60 by task swapper/0/0

CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted 7.4.0-rc6-g368c8aaaef5e-dirty #3 PREEMPT(full)
Call Trace:
 <IRQ>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 kasan_report (mm/kasan/report.c:595)
 uasp_status_data_cmpl (drivers/usb/gadget/function/f_tcm.c:737)
 dummy_timer (drivers/usb/gadget/udc/dummy_hcd.c:375 drivers/usb/gadget/udc/dummy_hcd.c:1576 drivers/usb/gadget/udc/dummy_hcd.c:2035)
 __hrtimer_run_queues (kernel/time/hrtimer.c:2079 kernel/time/hrtimer.c:2136)
 hrtimer_run_softirq (kernel/time/hrtimer.c:2153)
 handle_softirqs (kernel/softirq.c:669)
 __irq_exit_rcu (kernel/softirq.c:703 kernel/softirq.c:542 kernel/softirq.c:786)
 sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062 arch/x86/kernel/apic/apic.c:1062)
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt (./arch/x86/include/asm/idtentry.h:674)
 </TASK>
page last free stack trace:
 __free_frozen_pages (./include/linux/page_owner.h:26 mm/page_alloc.c:1415 mm/page_alloc.c:2971)
 transport_free_session (drivers/target/target_core_transport.c:635)
 tcm_usbg_drop_nexus (drivers/usb/gadget/function/f_tcm.c:1943)
 tcm_usbg_tpg_nexus_store (drivers/usb/gadget/function/f_tcm.c:1962)
 configfs_write_iter (fs/configfs/file.c:207 fs/configfs/file.c:229)
 vfs_write (fs/read_write.c:575 fs/read_write.c:667)
 ksys_write (fs/read_write.c:719)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
(Full KASAN report, including the allocation stack and the memory state, is in the gist as kasan_report_full.txt.)

Best,
Ruibo Lu
