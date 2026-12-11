Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009148;
	b=qDRO6crhND/20ynBOwuY7KlQ74BjBeasaTcKiu9w2EmEL2Zmr+1dRq/dg/9v9ZoveYCM
	 F6eVJ1FX+0XalasRilodKyPAIoLegw4M+4b/4elBciEcbpVXTxQFOHOJ++ldg/psbAaN5
	 r12SfDV1qhQOUsgkFrE6BEEaeG1psCfxi97bUiGjuxDnyk5Ljuz+llHefkxhiatcNrZUN
	 UdG6+VlLZimp2JbDBUM0rTUG9aFCBzbNfLnEWvcRV4Djj1jMnpYO6B6YWAEF/vQ0Nt6r2
	 mYzUzBXPtiMw3EWfzbW+OrzneBaY9JEoSPtdrpEjhtCy4XPa96e5Ig6JcZYknJOrYRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1/oNVnA1a6WsCD5ELodwNsnhUE/0zDCujEMLyMrZavs=;
	b=3S8NU8JS3VqsU3b3U9lb+cgh6lfhWxBkR6+cXdvCv0AIvSMVCTvoplHD1JxcLO531ii/
	 clIec5RBjAl/ImjFcw4Npnn5K5tv/RRme6QQleYnRdEtbHLkkO0jqsYijrcNODhlMaKwW
	 NQsYuxEkbZIVCSO8Y/a23a8dbOvsUto2Hjrmd2NSWz39oZa/CCpz32zeUe/NdUY9ydsv0
	 Q3w5/PS2BEjsPrwffUne5uF4X4ZLNl+FLhE7pB1yN60hdvmlMWwe0dsr2+RoUdfFB+SBL
	 T5eNcHaTWQZczf1RoXJEN3Ut3ORMmkxW6fm7NLJe/V/xuO0Scr69QKMkpuLQiBQNO/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OST1L6tA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFA9606A31A;
	Fri, 11 Dec 2026 17:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OST1L6tA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797009148;
	b=dEflAADMLXvCan6+DnGh46Pm/8FN/dahE0es73I1wd7w21nVUwnSc0VH9UZUJa+vmZNK
	 Ngr5AN89UEjHT2bBpqUThG3tlT2U9rcb9k13gQkUIe1lRYz/Jv0QuMexGNGaOTC4geLk9
	 voTn0pRFIfNATtIZhxE02WPNNymwlP+Wfkhd66E+2YWG5ICX3zYJzR8wkyTMQTF6y6FwP
	 J7BxPk7Mv+UBPrXiIOQNKIUrcazQi1c5DNEa7qXqbPpt9DTw2kjx7wOZgQlJjchqgF3d3
	 PXE/ySVKt3k60uJ1w0G1tHMt4Q85ZAAhtFnw/B3mBC8MtlzMGcGDcgS57oD0mS/V+6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1/oNVnA1a6WsCD5ELodwNsnhUE/0zDCujEMLyMrZavs=;
	b=A6XpVU1JhPVpIhW6pzunKniLnodcrQOSPNmza1RnhxJBdvJ7o4eU13lVGExhGDUrK4lI
	 9J4DKjzgavHCGyijoF4SHLQEnS4dCS/izUfxAebE/DDI02bFde6zx9YzrzAUO6Zu+J/uT
	 OsuwZaNS/BymE+2Gb/l5pTydviAvfvuoCAGYxl9KcpwJDC14qlV/RmZgWfrBdJBa/ej1Y
	 RA5oCFYG+Yi1dnRnmkTLrX9koKMP7MirIOd7ceG+nwgpvt3FPFzkmBUojVs1u4US/7URT
	 0XyNqp7pfb1q/WKW/nFHDwwddQ2jAiAuvUCx7Yb6UENVFoR3y6iUPTjrf+dh0ikWDuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 405ED1F01563;
	Fri, 11 Dec 2026 17:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009148;
	bh=1/oNVnA1a6WsCD5ELodwNsnhUE/0zDCujEMLyMrZavs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OST1L6tAQiDCMSo/hCVhlPiziU3HQ2CjGA4F2gPVA/XXnw389ZKDHMVFHilIcXnxl
	 jw506gvoHkMLCMepLdj72zoRqSO2VxtBJlzWu2xjS9iZL6SJPULJL3SYff4XFhHuPH
	 CRJ6YE0KBMu+6ypWhJGt2pzcQBKivGDhttW1r0HQBUXnshRP5uy6FTqcmZgqz88yap
	 CA6yl9CvuqLtfv8FIWVjbmvIDfB6DYkVz8A5k5eOL96NyFkKwzr5pSioEup99m97QA
	 WD7YaqSqlUopYRYQs+ER1KoJPunfZwF3z8f1aXEcNUbUH9qsX8I4nnizAbRgueuPBS
	 KNC4+7PBepy5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97ED45290B;
	Fri, 11 Dec 2026 17:12:26 +0000 (UTC)
From: Nicholas Velten via B4 Relay <devnull+nicholasfvelten.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:12:20 -0300
Subject: [PATCH v2] usb: gadget: f_phonet: don't free the net_device on
 failed registration
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-fix-phonet-free-on-failure-v2-1-816cfde079db@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPQuHGsC/42NQQ6CMBBFr0Jm7RhaoKgr72FYQBlgjLSkLURDu
 LsFL+Dy5b+8v4Inx+ThlqzgaGHP1kSQpwT0UJuekNvIIFOpRCpy7PiN02ANBewcEVqDXc2v2RF
 K1RZZkWvVqgZiYHIU7SP+qH7s5+ZJOuzF3RjYB+s+x/sidu+vo0WgwExfM51fqCxkee/HOJ21H
 aHatu0LkJVjiNYAAAA=
X-Change-ID: 20261014-fix-phonet-free-on-failure-26d5354c6d6b
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nguyen Quang Le Kien <khiemtranzo532001@gmail.com>, 
 syzbot+098999e05b6b877c01b3@syzkaller.appspotmail.com, 
 Nicholas Velten <nicholasfvelten@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797009141; l=4689;
 i=nicholasfvelten@gmail.com; s=20261014; h=from:subject:message-id;
 bh=JHJ28YtOhP65trdfedLuf3mSa5Xj/dE0VIiiOBkGeoU=;
 b=jC45jbFPu7NBGAb8sO281fuALI0YQznjH2NbmcMdMVEwUvalw+AdRvWnorJyBeQ30SIq2lumI
 YdaGT+W5a95DqxV1prdpNm5uVIbn+VxIaOCx4GpmTs+xco2jv6smhod
X-Developer-Key: i=nicholasfvelten@gmail.com; a=ed25519;
 pk=WVTZgm6yXQ+XrhULAObg4lwcHPhhxAXrAY+YY6svXzg=
X-Endpoint-Received: by B4 Relay for nicholasfvelten@gmail.com/20261014
 with auth_id=1173
X-Original-From: Nicholas Velten <nicholasfvelten@gmail.com>
Reply-To: nicholasfvelten@gmail.com
Content-Transfer-Encoding: 7bit

From: Nicholas Velten <nicholasfvelten@gmail.com>

gphonet_register_netdev() frees the net_device when register_netdev()
fails. That made sense when the device was registered once at module
load, but since the conversion to the function interface the device is
allocated in phonet_alloc_inst(), stored in phonet_opts->net and
registered from pn_bind(), which only sets phonet_opts->bound on
success. After a failed registration opts->net therefore points to
freed memory, and the next bind writes to it in gphonet_set_gadget():

  BUG: KASAN: slab-use-after-free in pn_bind+0x49a/0x500
  Write of size 8 at addr ffff888003e785d8 by task gadget_rereg/86
  Call Trace:
   pn_bind
   usb_add_function
   configfs_composite_bind
   ...
  Allocated by task 175:
   alloc_netdev_mqs
   phonet_alloc_inst
   ...
  Freed by task 86:
   kfree
   device_release
   kobject_put
   gphonet_register_netdev
   pn_bind
   ...

This is the "slab-use-after-free Write in pn_bind" that syzbot reports:
its free stack also goes through gphonet_register_netdev() from
pn_bind(), so the object is freed by the failed bind itself rather than
by a racing phonet_free_inst().

Stop freeing the device there; it belongs to the function instance and
phonet_free_inst() already frees it when it was never registered.
Dropping the free alone would make the retry hit the BUG_ON() in
register_netdevice(), because a registration that fails after
netdev_register_kobject() leaves the device NETREG_UNREGISTERED and it
cannot be registered again, so also refuse to register a device that is
not NETREG_UNINITIALIZED, as gether_register_netdev() does for the
Ethernet functions.

Reproduced with fail-nth fault injection on the allocations of the
write() to the gadget's UDC attribute, binding again without injection
after each failed bind, with a fresh phonet function instance per
iteration: without this change KASAN reports the use-after-free above at
the 15th injected allocation; with it, 300 iterations complete with no
KASAN report, and removing the function instance afterwards frees the
device without errors.

Fixes: fcbdf12ebef7 ("usb: gadget: f_phonet: convert to new function interface with backward compatibility")
Reported-by: syzbot+098999e05b6b877c01b3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=098999e05b6b877c01b3
Signed-off-by: Nicholas Velten <nicholasfvelten@gmail.com>
---
This is the f_phonet counterpart of my u_ether fix for the same retry
pattern:
https://lore.kernel.org/all/20261014-fix-gadget-netdev-reregister-v1-1-0fb91999da06@gmail.com/
Both patches are independent and apply on their own.

Nguyen, Cc'ing you because your "usb: gadget: f_phonet: fix
use-after-free in pn_bind" v3 targets the same syzbot report. The lock it
adds covers a pn_bind() vs phonet_free_inst() race, but the free stack in
the syzbot report (and in my reproduction) is in pn_bind() itself, via
gphonet_register_netdev(), so I don't think it addresses this
use-after-free. The two changes touch different functions and do not
conflict.

The reproducer is a small fail-nth program; I can post it if useful.
Not tested on architectures other than x86_64.

I used an AI assistant (Claude, claude-opus-5-5) to help analyze the
syzbot report, write the fail-nth reproducer and draft the patch and
changelog. I reviewed and tested the result myself. v1 disclosed this
with a trailer that has since been removed from the process docs, so
it is disclosed here instead.
---
Changes in v2:
- Drop the comment above the reg_state check (Greg)
- Drop the Assisted-by: trailer; AI use is disclosed above instead
- Link to v1: https://patch.msgid.link/20261014-fix-phonet-free-on-failure-v1-1-3c93c48e7527@gmail.com
---
 drivers/usb/gadget/function/f_phonet.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/function/f_phonet.c b/drivers/usb/gadget/function/f_phonet.c
index b1ee9a7c2e94..c2a22f388dfc 100644
--- a/drivers/usb/gadget/function/f_phonet.c
+++ b/drivers/usb/gadget/function/f_phonet.c
@@ -722,13 +722,10 @@ void gphonet_set_gadget(struct net_device *net, struct usb_gadget *g)
 
 int gphonet_register_netdev(struct net_device *net)
 {
-	int status;
+	if (net->reg_state != NETREG_UNINITIALIZED)
+		return -EINVAL;
 
-	status = register_netdev(net);
-	if (status)
-		free_netdev(net);
-
-	return status;
+	return register_netdev(net);
 }
 
 void gphonet_cleanup(struct net_device *dev)

---
base-commit: a90ee4305c4a5df72c11b31dacfdc76e00fcf78a
change-id: 20261014-fix-phonet-free-on-failure-26d5354c6d6b

Best regards,
--  
Nicholas Velten <nicholasfvelten@gmail.com>


