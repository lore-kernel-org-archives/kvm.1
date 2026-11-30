Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076131;
	b=E+G+O/M3vgeXkGMLHlcTKWeE2zMYl5w/AlzzOoAM1baAmmLui9iUmhe4AKCVD0sx4DKi
	 gcOSXnUGNCR2FqVdgUn0Kv4Atw9tUaiY8YgxQGoy6U5tfX6CF3dU73/nZJow+WwtaBBgq
	 BxBk2SmnIxDJahKjMacKWl513IvauaiJeugmvRB/7Q8Q9BcVt+iVgc1bUzPWee0BmDfAo
	 LAPADwICaiy9Bn9NqJOX32ydOeOc1/ckwe4HwQxiQoXnWaxf3ynRPBhJcAg/by3OFfoCF
	 VqMI/1xLCLhkPVskmcjpae/sJck+nY1IIEk115Cb8g5Vi1x+GRXeHLsDYaIlI52N3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=ujBPYQHZLsA9ip6QQAnT1W1gfF5/U2d9OE3M13NDsvc=;
	b=dUz8BLSqpTK4rt6M2HjrS67qiTXVSTujwlRZFP11awWWJqno2eVdw3Evss3ondj0dniz
	 SCSoT1y4f0f+sUmzHb+xsIqNbFqm75Ow47Jvf1kkoukqDjB/j0Vj/i/UKGu2SDuuVevFl
	 N/YzOilpVuO8NugO1Sal0PEXxWlZ8RKKddHtoMjv2zKGsJszh/JeYPI5TUrQxQPd0dY0x
	 Wn/0F5sdk33bn9tUiNpCbIVqoi96JOTpsrdPli5irxjFV9EHLkUD7dntsETXD8AUVYVJl
	 RRdml1ME8oERWQWBuYNxK7/wKQUDIQaIbFsIysVxUREBKiPt9k7Bgn8AC4UIhcUG4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXrizfHu;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B69606A688
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 22:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B69606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXrizfHu
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so95688635e9.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076129; x=1796680929; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ujBPYQHZLsA9ip6QQAnT1W1gfF5/U2d9OE3M13NDsvc=;
        b=YXrizfHul0hdlteG61+HMw9CXfTyGs/oCJKrH7pjiNKGh2kVKaaCg/pPrZbKSLVQjb
         zZDfuHUGnRqFvALZhXq2qnDq+KK4XgfisBRJeLtn3QwauhLTYHItrASrSnqs5rwJXAqQ
         xmhWvi0VW+aQ6D1O13eEKQ0AkIy6nG8K6NM806jsHs8oKvrDJtbb/mIN4kXw4R9yZ7jz
         z+Q56RtRFiVjBtUQT8skzW9Fzjzf668KWFUoa4Bc04KtX1t7j7GC6LNzanW/Ae0xCqjv
         LQUnekNoI2vNxftdP6jdUJla2qPqVoqUC6RcRu2yFO6xHNnZOsritCGT3osCkiybtJH8
         rZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076129; x=1796680929;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ujBPYQHZLsA9ip6QQAnT1W1gfF5/U2d9OE3M13NDsvc=;
        b=pIpaUAV0vx/sLR4aETnq/kPIGueyW5Q/p9EKsntjk8F7TlvM1cp+ie1khI+VKEgMG0
         w1T/QImw/zpZuRj2l4KaN58AEQpL1Hlf16jqqzYHzmehE4TE1dXmmnhwRjx2b3JX9FyA
         YCJBC+pFr0CIvJIy5VUvQVUpecjAcCW05gqIZQ3QGrzx+9DizznLuHkcGbDfdvC6oK5i
         cdCDofzOYnCIdsesPQXiq5vFa4vlDflF2yj6O8rxhStFUSV95r6DNk/I2gXbg8vB/GtY
         j/RihgHOZUS9aDEESdbnArflyUBjvbl8UhHfT70Iu4jxINy6xjAKfOiZ/hyBIaK3fL1m
         ZyFA==
X-Forwarded-Encrypted: i=1; AL+hErEe8vUlKE2keVb3HA/PR3ANDeJYVgjKXIXXHdhS0+cw2iVqUytvW+SQbbgJu4tifpEBeAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/J2RhAUz513UowiXTCplaG9hj1Bow24+CXQ+cvlvKhdZhT7mj5
	zyGOwFhbpdwtrgD/cESQWiUv2jTdYJKbmb/YsJ1AfYwya9WWqEOKDIwo
X-Gm-Gg: AZFdTZcqnNQS7UNi52IWUrAPtO4RwhHWu/0SPQbgxHNbOm8v91+r/rY7cjgH4o3rcQ3
	Ymq0Xbhcar0Oj1XeErogOmfMmzdWUYfuC4WvZnAm5owJxdXxM6pB74N2lP8yLTr1LsCO5d5ZAfg
	kYcVQo7rrfxDbeQZ9QXkYSXl/o3YDmqHTb6G3oZT7w4AUqbjZ5ieBSnJI4SnT4R2zVU5VUvskdC
	PEgsCtPGzls5bO4hOgmMkQEjW2MDC596PsRrDGB1Bc7dmJH015y1cdPLb/nBfFKHqjVWrDVrBAA
	VRrYj2FiGJKcuqCiviWHjnK29PH6HJxcBitclonVyC4q1DIujANNlMi5Qf6WOlvHTPyQw0ka5Ly
	w39q0Sm2fQoI+vUHNvDEzRwgqgoVo2Vo5Q1xVm3a+TH5X7bXdQw+pgU8+PKKe1eyavBPs40Acae
	tW0N4Aq+YyD4Kejj1jEG4jIyZOcZdZDoAG3WyaqFc5Xzt51asx8931SbZJXz7SbeVB29NLtiVSN
	l3wsKWWETLHksuiphY2JqvRSObcVCpB9QGrNAMNzG1MYOLiU+ahXIm2ThFRNZXxWbmzElYmb7Ty
	dqRGH8M4z383efUeqNI8R39XJ9nQcaF516jTpPpCWSGa5XZ4Lg==
X-Received: by 2002:a05:6000:491b:b0:490:9fe2:6a2d with SMTP id ffacd0b85a97d-4abb0a710c2mr62414672f8f.26.1796076129043;
        Mon, 30 Nov 2026 14:02:09 -0800 (PST)
Received: from smtpclient.apple ([91.136.216.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm61456348f8f.23.2026.11.30.14.02.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:08 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH kvmtool] Set the VCPU affinity with sched_setaffinity()
 (for musl compatibility)
From: Mika Tammi <mikatammi@gmail.com>
In-Reply-To: <aw2A2LFXowPvS4yV@raptor>
Date: Mon, 30 Nov 2026 23:01:56 +0100
Cc: Will Deacon <will@kernel.org>,
 Julien Thierry <julien.thierry.kdev@gmail.com>,
 kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <56EA06C0-94D1-4EAB-ACF9-4E1D45FD2A26@gmail.com>
References: <20261128061232.64870-1-mikatammi@gmail.com>
 <aw2A2LFXowPvS4yV@raptor>
To: Alexandru Elisei <alexandru.elisei@arm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Alexandru,

Thanks for looking at this.

On Mon, Nov 30, 2026 at 01:57:44PM +0000, Alexandru Elisei wrote:
> To be honest, now that kvm_create_vcpu_thread() doesn't set the =
affinity,
> it can be removed entirely and kvm_cmd_run_work() reverted to calling
> pthread_create() directly, as before commit 4c90ccf4c593. I don't feel
> strongly about removing it or leaving it as it is.

I'll remove it in a second patch on top in v2, so that the fix itself
stays small.

> > +		ret =3D sched_setaffinity(0, sizeof(cpu_set_t), =
affinity);
>
> That's not the size of kvm->vcpu_affinity though:
>
> 	kvm->vcpu_affinity =3D CPU_ALLOC(NR_CPUS);

Right. I took sizeof(cpu_set_t) over from the sched_setaffinity() call
that was there before 4c90ccf4c593; the pthread_attr_setaffinity_np()
call has it too. v2 passes CPU_ALLOC_SIZE(NR_CPUS).

> Since the --vcpu-affinity parser allows values up to NR_CPUS - 1, can =
you
> check that using cpusetsize=3DCPU_ALLOC_SIZE(NR_CPUS) works as =
intended? For
> musl too?

It does, with glibc and with musl. As you thought, a cpusetsize larger
than the kernel's mask isn't an error for sched_setaffinity():
get_user_cpu_mask() in kernel/sched/syscalls.c cuts the length down to
cpumask_size(), so the kernel ignores the bits beyond its own mask. The
EINVAL that the man page describes is from sched_getaffinity(), when
the mask is too small. glibc (2.44) and musl (1.2.6) both hand
cpusetsize to the system call unchanged.

I ran lkvm with CPU_ALLOC_SIZE(NR_CPUS) on 8-CPU hosts running Linux
6.18: on x86_64 (1032 bytes) with glibc, musl and static musl, and on
arm64 (512 bytes) with glibc and static musl. All of them behave the
same:

  -c 2 --vcpu-affinity 2-3    the VCPU threads may run on CPUs 2-3, the
                              other threads that lkvm creates on 0-7
  --vcpu-affinity 3,2000      the VCPU threads may run on CPU 3
  --vcpu-affinity 100, 2000   "sched_setaffinity: Invalid argument"
  or NR_CPUS - 1

Master's glibc build gives the same CPUs, and "unable to create KVM
VCPU thread: Invalid argument" for the last three. A static musl lkvm
on QEMU rv32 and rv64 KVM hosts (64 bytes) boots a guest with
--vcpu-affinity 0.

I don't have a host with more than 1024 CPUs, so for the CPUs that
sizeof(cpu_set_t) left out I can only go by the kernel code.

Thanks,
Mika Tammi


> On 30. Nov 2026, at 14.57, Alexandru Elisei <alexandru.elisei@arm.com> =
wrote:
>=20
> Hi Mika,
>=20
> Sorry for this, didn't realize that the 'np' in =
pthread_attr_setaffinity_np
> stands for 'nonportable'.
>=20
> On Sat, Nov 28, 2026 at 07:12:32AM +0100, Mika Tammi wrote:
>> Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
>> threads") creates the VCPU threads with =
pthread_attr_setaffinity_np().
>> That is a glibc extension, which musl doesn't have, so kvmtool no =
longer
>> builds with musl:
>>=20
>>  util/util.c:221:23: error: implicit declaration of function =
'pthread_attr_setaffinity_np'; did you mean 'pthread_setaffinity_np'? =
[-Wimplicit-function-declaration]
>>=20
>> musl can only set the affinity of a thread that already exists. If =
the
>> thread that creates a VCPU thread did that, the VCPU could run before
>> its affinity is in place, and on arm64 KVM_RUN fails on a CPU that =
the
>> VCPU's PMU doesn't support. So have each VCPU thread set its own
>> affinity as the first thing it does, with sched_setaffinity(), as
>> kvmtool called it before that commit. As that commit intended, only =
the
>> VCPU threads get the affinity.
>>=20
>> Fixes: 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU =
threads")
>> Assisted-by: Claude:claude-fable-5-2
>> Signed-off-by: Mika Tammi <mikatammi@gmail.com>
>> ---
>> Tested with nixpkgs' kvmtool package at kvmtool master =
(4b4aceb1dae7).
>> The x86_64 builds with musl, dynamic and static, fail as above and
>> build with this patch, as do x86_64 with glibc and cross builds for
>> arm64, riscv32 and riscv64. On an 8-CPU x86_64 host with
>> -c 2 --vcpu-affinity 2-3, the VCPU threads may run only on CPUs 2-3 =
and
>> the other threads that lkvm creates on all eight, with glibc and musl
>> alike and as with master's glibc build, and the guest boots. A static
>> musl lkvm on QEMU rv32 and rv64 KVM hosts boots a guest with
>> --vcpu-affinity 0. For arm64 I could only compile it.
>>=20
>> With CPUs that can't be used, each VCPU thread now fails with
>> "sched_setaffinity: Invalid argument", where pthread_create() failed
>> before.
>>=20
>> kvm_create_vcpu_thread() no longer uses its kvm argument. I left it
>> alone to keep this fix small, and can send a cleanup on top if you
>> would like one.
>=20
> To be honest, now that kvm_create_vcpu_thread() doesn't set the =
affinity,
> it can be removed entirely and kvm_cmd_run_work() reverted to calling
> pthread_create() directly, as before commit 4c90ccf4c593. I don't feel
> strongly about removing it or leaving it as it is.
>=20
>>=20
>> builtin-run.c | 14 ++++++++++++++
>> util/util.c   | 19 +------------------
>> 2 files changed, 15 insertions(+), 18 deletions(-)
>>=20
>> diff --git a/builtin-run.c b/builtin-run.c
>> index f06231e..e366ce9 100644
>> --- a/builtin-run.c
>> +++ b/builtin-run.c
>> @@ -323,10 +323,24 @@ out_free:
>>=20
>> static void *kvm_cpu_thread(void *arg)
>> {
>> + cpu_set_t *affinity;
>> char name[16];
>> + int ret;
>>=20
>> current_kvm_cpu =3D arg;
>>=20
>> + /*
>> +  * The thread sets its own affinity, before it runs the VCPU.
>> +  * pthread_attr_setaffinity_np() could create the thread with it,
>> +  * but is a glibc extension, which musl doesn't have.
>> +  */
>> + affinity =3D current_kvm_cpu->kvm->vcpu_affinity;
>> + if (affinity) {
>> + ret =3D sched_setaffinity(0, sizeof(cpu_set_t), affinity);
>=20
> That's not the size of kvm->vcpu_affinity though:
>=20
> kvm->vcpu_affinity =3D CPU_ALLOC(NR_CPUS);
>=20
> =46rom man 2 sched_setaffinity:
>=20
> 'The underlying system calls (which represent CPU masks as bit masks =
of type
> unsigned long *) impose no restriction on the size of the CPU mask.  =
However,
> the cpu_set_t data type used by glibc has a fixed size of 128 bytes, =
meaning
> that the maximum CPU number that can be represented is 1023.  If the =
kernel CPU
> affinity mask is larger than 1024, then calls of the form:
>=20
>           sched_getaffinity(pid, sizeof(cpu_set_t), &mask);
>=20
> fail with the error EINVAL, the error produced by the underlying =
system call for
> the case where the mask size specified in cpusetsize is smaller than =
the size of
> the affinity mask used by the kernel.'
>=20
> Grepping for NR_CPUS results in:
>=20
> $ ag '^#define NR_CPUS'
> powerpc/include/asm/kernel.h
> 6:#define NR_CPUS 2048
>=20
> x86/include/asm/kernel.h
> 6:#define NR_CPUS 8196
>=20
> arm64/include/asm/kernel.h
> 6:#define NR_CPUS 4096
>=20
> riscv/include/asm/kernel.h
> 6:#define NR_CPUS 512
>=20
> mips/include/asm/kernel.h
> 6:#define NR_CPUS 256
>=20
> which represents the maximum host kernel value for CONFIG_NR_CPUS =
(checked
> for arm64 and x86).
>=20
> The man 2 sched_setaffinity also says this:
>=20
> 'On  success,  the  raw sched_getaffinity() system call returns the =
number
> of bytes placed copied into the mask buffer; this will be the minimum =
of
> cpusetsize and the size (in bytes) of the cpumask_t data type that is =
used
> internally by the kernel to represent the CPU set bit mask.'
>=20
> and since in my own tests, on a kernel with CONFIG_NR_CPUS=3D512, when =
using
> cpusetsize=3D128 (1024 CPUs) no error happened, that suggests to me =
that a
> cpusetsize value larger than what the kernel implements is not =
considered
> an error.
>=20
> Since the --vcpu-affinity parser allows values up to NR_CPUS - 1, can =
you
> check that using cpusetsize=3DCPU_ALLOC_SIZE(NR_CPUS) works as =
intended? For
> musl too?
>=20
> Thanks,
> Alex
>=20
>> + if (ret =3D=3D -1)
>> + die_perror("sched_setaffinity");
>> + }
>> +
>> sprintf(name, "kvm-vcpu-%lu", current_kvm_cpu->cpu_id);
>> kvm__set_thread_name(name);
>>=20
>> diff --git a/util/util.c b/util/util.c
>> index c4ee033..59855d6 100644
>> --- a/util/util.c
>> +++ b/util/util.c
>> @@ -210,29 +210,12 @@ void *mmap_guest_memfd(struct kvm *kvm, u64 =
size)
>> int kvm_create_vcpu_thread(struct kvm *kvm, pthread_t *thread,
>>    void *(*start_routine)(void *), void *arg)
>> {
>> - pthread_attr_t attr;
>> - cpu_set_t *affinity;
>> int ret;
>>=20
>> - pthread_attr_init(&attr);
>> -
>> - affinity =3D kvm->vcpu_affinity;
>> - if (affinity) {
>> - ret =3D pthread_attr_setaffinity_np(&attr, sizeof(cpu_set_t), =
affinity);
>> - if (ret) {
>> - /* Set errno so the caller can call die_perror(). */
>> - errno =3D ret;
>> - /* kvmtool treats a negative return value as an error. */
>> - return -ret;
>> - }
>> - }
>> -
>> - ret =3D pthread_create(thread, &attr, start_routine, arg);
>> + ret =3D pthread_create(thread, NULL, start_routine, arg);
>> if (ret)
>> errno =3D ret;
>>=20
>> - pthread_attr_destroy(&attr);
>> -
>> return -ret;
>> }
>>=20
>> --=20
>> 2.54.0 (Apple Git-157)


