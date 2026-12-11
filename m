Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999796;
	b=J6FBhPHx4Vtil+xlR7RRTOSj1bgT5BYH6x6SjikAWACR35nxMenSj7UNz32CLvBsN6m7
	 U5f0YgZSFXQ1CXN+/1EwvRiI5GDd/F/qLDakDVnaHM25OkQJiL45VptqpCBu+7J+DFZXB
	 UZWAmjkin9aoWseaE6igk/lqR2KJq5AXlQjcaJy9PgpWjVh0/Fb0zRKaC0haoM8wU6cPV
	 GHYE3H0ta+dq6NhLndXoAVW4njkXQiZNzKUO1mj9mvGAKVgmBWS76g9mQvn/aYuSdK2dh
	 P/dDtkWW45zAcDGCotLTbcw9hLPz2ZbC0Jr01u06RQ2RuNOEhAOpCR3QHZB8fe00ogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999796;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EgIrRkCTLz2GVuvM1pQW4hQUE5Z54b7T4lrdtYTNQa4=;
	b=ufNEp8GERVTbx1M8HByH5jGXSVebpDnc3hMUN5K5KK57UBvtapuYza4X0SudckmIMLoa
	 0V0A7zHVgGDHepPeGlS4cdGaCPVBgBMykxa8hYeDpHQq7gg5BiV0N+9z9vzVazAmfRzRz
	 V3uEvk872D+1i3ngK1+6Msb1BmCWA+HArh8LoYDHmlZnmayczLrzSYk6xIvd8BO0wAh0o
	 cy17qt3FIy0S9VKI+VPYeewINUUtlKPqxnlfjwE1oPp+Dwk/GL6H4zOIj1TJdXug/Y6rC
	 B53U0aWIBC7cLXhSKlPXyHPyu8+l+tirECPaSDwDrduNOm825qolF3FOat8wds4X60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nX9h7ScR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DD5606A327;
	Fri, 11 Dec 2026 14:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nX9h7ScR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AFDA1F01562;
	Fri, 11 Dec 2026 14:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796999796;
	bh=EgIrRkCTLz2GVuvM1pQW4hQUE5Z54b7T4lrdtYTNQa4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nX9h7ScRxaYPGEID6WLP6r4BA57fokdJ1AvBxcrGo6yin38rr/F5AZ4TVK2B4J774
	 TzIUYsemDmvGfwVaTqsYAFmZLr64DSaO3OqCrQD0dtK3QTW1dW3ohpj0Anz/KEQ2m8
	 EmKZ6suKcz4zjFjUEYHBB5YtD3ZTVYX/7skFodX0=
Date: Fri, 11 Dec 2026 15:36:33 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mohammad Mosafer <mohsafer@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Palla Raghunath <raghunathpalla.0209@gmail.com>
Subject: Re: [PATCH v5] usb: gadget: f_fs: fix use-after-free in ffs_closed()
 on umount
Message-ID: <2026121110-had-gooey-933b@gregkh>
References: <2026120316-slicer-twiddle-2f8c@gregkh>
 <20261204182530.178997-1-mohsafer@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204182530.178997-1-mohsafer@gmail.com>

On Fri, Dec 04, 2026 at 06:25:30PM +0000, Mohammad Mosafer wrote:
> ffs_free_inst() releases the ffs_dev with ffs_release_dev() and only
> then re-acquires ffs_dev_lock to free it with _ffs_free_dev().  In
> between, the dev is still linked on the ffs_devices list while already
> marked unmounted, so a concurrent mount(2) of functionfs finds it by
> name in ffs_acquire_dev() and links a fresh ffs_data to the doomed dev
> (ffs_data->private_data = dev).  _ffs_free_dev() then kfrees the dev,
> and when that mount is torn down, ffs_closed() dereferences the stale
> ffs->private_data:
> 
>   BUG: KASAN: slab-use-after-free in ffs_data_clear+0x438/0x530
>   Write of size 1 at addr ffff88810594664a by task repro/116
>     ffs_data_clear+0x438/0x530
>     ffs_fs_kill_sb+0x7b/0x510
>     deactivate_locked_super+0xa9/0x200
>     cleanup_mnt+0x255/0x380
>     ... reached via umount(2)
>   Freed by task 112:
>     kfree+0x127/0x3b0
>     ffs_free_inst+0x10c/0x1a0
>     usb_put_function_instance+0x8a/0xc0
>     configfs_rmdir+0x773/0x9c0
>   Allocated by task 113:
>     ffs_alloc_inst+0x109/0x360
>     function_make+0x138/0x330
>     configfs_mkdir+0x48b/0x1090
> 
> Hold ffs_dev_lock across the release and the free so that a released
> dev is never findable, splitting ffs_release_dev() into a lock-assuming
> _ffs_release_dev() (matching the _ffs_* convention in this file) and
> enforcing its caller-holds-the-lock contract with lockdep_assert_held().
> For the same reason, re-read ffs->private_data under ffs_dev_lock in
> ffs_data_put(): the argument read there was unlocked, so a concurrent
> ffs_free_inst() could unlink and free the dev while the putter waited
> on the mutex, and the subsequent ffs_release_dev() would dereference
> the freed dev.  The now unreached ffs_release_dev() wrapper is dropped;
> its remaining callers use _ffs_release_dev() with the lock held.
> 
> The race was reproduced with a multi-threaded harness racing configfs
> mkdir/rmdir of the ffs instance against mount/umount of functionfs on
> a KASAN kernel: the unpatched kernel reports the use-after-free
> reliably (6/6 runs), the patched kernel survives an extended soak with
> identical churn (5/5 runs clean).
> 
> Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
> Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
> Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>
> ---
> 
> Hi Greg,
> 
> No, that one fixes a different use-after-free.  Shuangpeng's patch is
> about struct ffs_data: ffs_func_unbind() keeps using ffs after
> functionfs_unbind() has dropped the bind reference, so that patch moves
> that call to the end of the function.  This patch is about struct
> ffs_dev: ffs_free_inst() releases the dev, drops ffs_dev_lock, and only
> then takes it again to free the dev; in between a concurrent mount(2)
> still finds the released dev on ffs_devices in ffs_acquire_dev() and
> attaches to it.  That patch only reorders ffs_func_unbind() and leaves
> ffs_free_inst(), ffs_acquire_dev() and ffs_release_dev() as they are,
> so that window is unchanged.  No gadget bind is involved: the syzbot
> report has only configfs mkdir/rmdir and umount frames, and the
> reproducer never links the function into a configuration or binds a
> UDC, so ffs_func_unbind() is not called at all.
> 
> Checked on v7.3 + KASAN with the same reproducer (60 s and 300 s runs),
> counting the KASAN report quoted above:
> 
>                                KASAN report  clean
>   unpatched                             6/6  -
>   ffs_func_unbind fix alone             4/6  1/6
>   that fix + this patch                   0  6/6
>   this patch alone                        0  5/5
> 
> One more run with the ffs_func_unbind fix alone ended in an Oops in
> ffs_closed() instead of a KASAN report: a NULL dereference on
> 
> 	opts->func_inst.group.cg_item.ci_parent->ci_parent;
> 
> That one does not need this race.  A concurrent rmdir clears ci_parent
> between its check and its use there, and a 20 ms stall at that point
> reproduces the same Oops on this patch with no use-after-free involved.
> So that run says nothing about this race, and I have left it out of the
> table.
> 
> This does fix the same race as Raghunath's patch [1], which I see is in
> your usb-testing tree.  Its change to ffs_free_inst() is the same as
> the one here.  What this patch does in addition is ffs_data_put(),
> where the last put still does:
> 
> 	ffs_data_clear(ffs);
> 	ffs_release_dev(ffs->private_data);
> 
> The pointer is read before ffs_lock is taken.  If ffs_free_inst() runs
> in between (the putter is preempted right there), the putter goes on to
> read ffs_dev->mounted from a dev that has just been freed.  With this
> patch the read happens under the lock and sees the NULL that
> ffs_free_inst() left behind.
> 
> The plain reproducer does not hit that second window: 5/5 runs
> are clean with Raghunath's patch alone.  With the putter stalled for 20 ms
> between that read and the lock, KASAN reports on that tree in 4 of
> 11 runs (a hit needs the rmdir of that very instance to land inside
> the stall):
> 
>   BUG: KASAN: slab-use-after-free in ffs_data_put+0x2dd/0x300
>   Read of size 1 at addr ffff8881091a4849 by task repro/116
>     ffs_data_put+0x2dd/0x300
>     deactivate_locked_super+0xa9/0x200
>     cleanup_mnt+0x9a/0x130
>   Freed by task 112:
>     kfree+0x127/0x3b0
>     ffs_free_inst+0x1d7/0x290
>     usb_put_function_instance+0x8a/0xc0
>     configfs_rmdir+0x773/0x9c0
> 
> and not with this patch and the same stall (11/11 runs clean).
> 
> If you would rather keep Raghunath's patch, I can send the ffs_data_put()
> part as a follow-up on top of it.
> 
> Reproducer, the script that builds and checks each of these trees, and
> the logs: https://github.com/mohsafer/linux-kernel-ffs-uaf-fix
> 
> [1] https://lore.kernel.org/r/20261204055346.42890-1-raghunathpalla.0209@gmail.com

Does not apply to the usb-next branch, please rebase and resend.

thanks,

greg k-h
